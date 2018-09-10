From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deepin-image-viewer: init at 1.2.23
Date: Mon, 10 Sep 2018 04:56:02 +0000
Message-ID: <46463.c419787150@nixpkgs.nixlore.dev>
In-Reply-To: <46463@nixpkgs.nixlore.dev>
References: <46463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46463#issuecomment-419787150
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46463&attempt_id=f7819cc0-e08e-457b-b4c4-93f578f444df)

Attempted: deepin.deepin-image-viewer

Partial log (click to expand)
```
 const DBImgInfoList DBManager::getInfosByTimeline(const QString &timeline) const
                                                                  ^~~~~~~~
g++ -Wl,-O1 -Wl,-rpath,/nix/store/9vmpf45lb6vi20ihamrv68sfphpd7lia-qtbase-5.11.1/lib -Wl,-rpath-link,/nix/store/9vmpf45lb6vi20ihamrv68sfphpd7lia-qtbase-5.11.1/lib -o deepin-image-viewer bottomtoolbar.o extensionpanel.o mainwidget.o mainwindow.o toptoolbar.o albumdelegate.o albumpanel.o albumsview.o imagesview.o topalbumtips.o albumbtcontent.o timelinepanel.o timelinepanel_menu.o timelinedelegate.o timelineitem.o timelinemodel.o timelineview.o timelineframe.o timelinebtcontent.o navigationwidget.o viewpanel.o ttlcontent.o ttmcontent.o imageinfowidget.o viewpanel_menu.o viewpanel_floating.o imageview.o graphicsitem.o thumbnailwidget.o lockwidget.o slideeffect.o slideeffect_blinds.o slideeffect_enter.o slideeffectplayer.o slideeffect_tile.o slideshowpanel.o slideeffect_switcher.o slideeffect_circle.o filedeletedialog.o albumdeletedialog.o albumcreatedialog.o dirimportdialog.o aboutdialog.o imginfodialog.o dialog.o importframe.o popupmenustyle.o thumbnaillistview.o tooltip.o imagebutton.o blureframe.o processtooltip.o scrollbar.o scaleslider.o slider.o blureinfoframe.o separator.o thumbnaildelegate.o loadingicon.o pushbutton.o themewidget.o formlabel.o elidedlabel.o returnbutton.o dspinner.o toast.o printoptionspage.o printhelper.o imageutils.o baseutils.o shortcut.o snifferimageformat.o signalmanager.o wallpapersetter.o commandline.o configsetter.o divdbuscontroller.o exporter.o globaleventfilter.o dbmanager.o viewerthememanager.o importer.o defaultimageviewer.o deepinimageviewerdbus.o mimesappsmanager.o settingswindow.o titlebutton.o titleframe.o contentsframe.o slideshowframe.o shortcutframe.o title.o slideshowpreview.o shortcuteditor.o scanpathsdialog.o scanpathsitem.o volumemonitor.o main.o application.o qrc_frametheme.o qrc_albumtheme.o qrc_timelinetheme.o qrc_viewtheme.o qrc_dialogs.o qrc_widgetstheme.o qrc_settings.o qrc_dirwatcher.o qrc_resources.o moc_bottomtoolbar.o moc_extensionpanel.o moc_mainwidget.o moc_mainwindow.o moc_toptoolbar.o moc_albumdelegate.o moc_albumpanel.o moc_albumsview.o moc_imagesview.o moc_topalbumtips.o moc_albumbtcontent.o moc_timelinepanel.o moc_timelinedelegate.o moc_timelinemodel.o moc_timelineview.o moc_timelineframe.o moc_timelinebtcontent.o moc_navigationwidget.o moc_viewpanel.o moc_ttlcontent.o moc_ttmcontent.o moc_imageinfowidget.o moc_imageview.o moc_thumbnailwidget.o moc_lockwidget.o moc_slideeffect.o moc_slideeffectplayer.o moc_slideshowpanel.o moc_modulepanel.o moc_filedeletedialog.o moc_albumdeletedialog.o moc_albumcreatedialog.o moc_dirimportdialog.o moc_aboutdialog.o moc_imginfodialog.o moc_dialog.o moc_importframe.o moc_popupmenustyle.o moc_thumbnaillistview.o moc_tooltip.o moc_imagebutton.o moc_blureframe.o moc_processtooltip.o moc_scrollbar.o moc_scaleslider.o moc_slider.o moc_blureinfoframe.o moc_separator.o moc_thumbnaildelegate.o moc_pushbutton.o moc_themewidget.o moc_formlabel.o moc_elidedlabel.o moc_returnbutton.o moc_dspinner.o moc_toast.o moc_printoptionspage.o moc_printhelper.o moc_shortcut.o moc_signalmanager.o moc_wallpapersetter.o moc_commandline.o moc_configsetter.o moc_divdbuscontroller.o moc_exporter.o moc_globaleventfilter.o moc_dbmanager.o moc_viewerthememanager.o moc_importer.o moc_deepinimageviewerdbus.o moc_mimesappsmanager.o moc_titlebutton.o moc_titleframe.o moc_contentsframe.o moc_slideshowframe.o moc_shortcutframe.o moc_title.o moc_slideshowpreview.o moc_shortcuteditor.o moc_scanpathsdialog.o moc_scanpathsitem.o moc_volumemonitor.o moc_application.o   -L/nix/store/gzkvcz67l1lrp93hav6fb7yl24yrqxv3-libGL-1.0.0/lib -lfreeimage -L/nix/store/wyi5irx4pczvpkkd6n8kfna2lb4na9nl-libX11-1.6.6/lib -lX11 -L/nix/store/qhak0rc2a6lvkmazjxw0iyiz9rnz4hn3-libXext-1.3.3/lib -lXext -L/nix/store/63hpm4l1klfvf328xf3dkfcmm59imx1s-libexif-0.6.21/lib -lexif -L/nix/store/2b6yigc7nzlkhd21jx0lrq7lm6nqqbrq-dtkcore-2.0.9/lib -L/nix/store/snlyh8a7hssz64gmdk0ca8iw8gnd21cm-dtkwidget-2.0.9.3/lib -ldtkwidget -ldtkcore -L/nix/store/8klbwrnv76g2fz8p8rbcg0qg3y5q3hhr-glib-2.56.0/lib -lgio-2.0 -lgobject-2.0 -lglib-2.0 -L/nix/store/1kzz3m0bp572d2k59cxbx0ycz9pq3jxm-qtsvg-5.11.1/lib -lQt5Svg -L/nix/store/9vmpf45lb6vi20ihamrv68sfphpd7lia-qtbase-5.11.1/lib -L/lib -lQt5PrintSupport -lQt5OpenGL -lQt5Widgets -L/nix/store/d6wkvzpvxfvrn9irk0hqd8dm5s8iizp5-qtx11extras-5.11.1/lib -lQt5X11Extras -lQt5Gui -lQt5Sql -lQt5DBus -lQt5Concurrent -lQt5Core -L/nix/store/2nivr70a2lzsyylg3i9rm778619z3njg-libglvnd-1.0.0/lib -lGL -lpthread
/nix/store/73y29dnrscrhsg0fzqnj1w0dbrq69flz-freeimage-3.17.0/lib/libfreeimage.so: undefined reference to `png_init_filter_functions_neon'
collect2: error: ld returned 1 exit status
make[1]: *** [Makefile:758: deepin-image-viewer] Error 1
make[1]: Leaving directory '/build/source/viewer'
make: *** [Makefile:46: sub-viewer-make_first] Error 2
builder for '/nix/store/ypk46hi9nfzp8p7xz6gkssmbdnig1qzz-deepin-image-viewer-1.2.23.drv' failed with exit code 2
error: build of '/nix/store/ypk46hi9nfzp8p7xz6gkssmbdnig1qzz-deepin-image-viewer-1.2.23.drv' failed
```
