import 'dart:async';

import 'package:fl_clash/common/common.dart';
import 'package:fl_clash/enum/enum.dart';
import 'package:fl_clash/providers/config.dart';
import 'package:fl_clash/state.dart';
import 'package:fl_clash/views/config/general.dart';
import 'package:fl_clash/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class OnlinePanel extends ConsumerWidget {
  const OnlinePanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final panel = ref.watch(
      appSettingProvider.select((state) => state.dashboardPanel),
    );
    return SizedBox(
      height: getWidgetHeight(context, 1),
      child: CommonCard(
        info: Info(label: appLocalizations.onlinePanel, iconData: Icons.launch),
        onPressed: () async {
          final externalController = ref.read(
            patchClashConfigProvider.select(
              (state) => state.externalController,
            ),
          );
          if (externalController != ExternalControllerStatus.open) {
            unawaited(
              showSheet(
                context: context,
                props: const SheetProps(expandable: false),
                builder: (_, type) => AdaptiveSheetScaffold(
                  title: appLocalizations.externalController,
                  type: type,
                  body: generateListView(
                    shrinkWrap: true,
                    generateSection(items: const [ExternalControllerItem()]),
                  ),
                ),
              ),
            );
            return;
          }

          await openDashboardPanel(ref);
        },
        child: Container(
          padding: baseInfoEdgeInsets.copyWith(top: 0),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: globalState.measure.bodyMediumHeight + 2,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        appLocalizations.openDashboard(panel.label),
                        style: context.textTheme.bodyMedium?.toLight.adjustSize(
                          0,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
