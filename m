From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Switch default KDE to 5.5 Plasma.
Date: Tue, 19 Apr 2016 06:29:36 +0000
Message-ID: <14369.c211755538@nixpkgs.nixlore.dev>
In-Reply-To: <14369@nixpkgs.nixlore.dev>
References: <14369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14369#issuecomment-211755538
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Application:  (), signal: Aborted
Using host libthread_db library "/nix/store/pv9sza1cf2kpawck7wbwdnhlip5h57lg-glibc-2.23/lib/libthread_db.so.1".
To enable execution of this file add
    add-auto-load-safe-path /nix/store/ikzdbd65z7453spdvm05r0izd56zdvkx-gcc-4.9.3/lib/libstdc++.so.6.0.20-gdb.py
line to your configuration file "/home/joelmo/.gdbinit".
To completely disable this security protection add
    set auto-load safe-path /
line to your configuration file "/home/joelmo/.gdbinit".
For more information about this security protection see the
"Auto-loading safe path" section in the GDB manual.  E.g., run from the shell:
    info "(gdb)Auto-loading safe path"
[KCrash Handler]
#5  0x00007fbd62579297 in raise () from /nix/store/pv9sza1cf2kpawck7wbwdnhlip5h57lg-glibc-2.23/lib/libc.so.6
#6  0x00007fbd6257a69a in abort () from /nix/store/pv9sza1cf2kpawck7wbwdnhlip5h57lg-glibc-2.23/lib/libc.so.6
#7  0x00007fbd6319925e in QMessageLogger::fatal(char const*, ...) const () from /nix/store/35kbn3ap7ypmzbvn0y64lip3vp96ijnf-qtbase-5.5.1/lib/libQt5Core.so.5
#8  0x00007fbd6372ec6c in QWindowPrivate::init() () from /nix/store/35kbn3ap7ypmzbvn0y64lip3vp96ijnf-qtbase-5.5.1/lib/libQt5Gui.so.5
#9  0x00007fbd637647b9 in QPaintDeviceWindow::QPaintDeviceWindow(QPaintDeviceWindowPrivate&, QWindow*) () from /nix/store/35kbn3ap7ypmzbvn0y64lip3vp96ijnf-qtbase-5.5.1/lib/libQt5Gui.so.5
#10 0x00007fbd63765081 in QRasterWindow::QRasterWindow(QWindow*) () from /nix/store/35kbn3ap7ypmzbvn0y64lip3vp96ijnf-qtbase-5.5.1/lib/libQt5Gui.so.5
#11 0x00007fbd6ad31a76 in ScreenLocker::AbstractLocker::AbstractLocker() () from /nix/store/dfp7r09q3pqxv9yhmbpf8a65n06pmppv-kscreenlocker-5.5.5/lib/libKScreenLocker.so.5
#12 0x00007fbd6ad3ec69 in ScreenLocker::X11Locker::X11Locker() () from /nix/store/dfp7r09q3pqxv9yhmbpf8a65n06pmppv-kscreenlocker-5.5.5/lib/libKScreenLocker.so.5
#13 0x00007fbd6ad32a5b in ScreenLocker::KSldApp::showLockWindow() () from /nix/store/dfp7r09q3pqxv9yhmbpf8a65n06pmppv-kscreenlocker-5.5.5/lib/libKScreenLocker.so.5
#14 0x00007fbd6ad34313 in ScreenLocker::KSldApp::lock(ScreenLocker::EstablishLock) () from /nix/store/dfp7r09q3pqxv9yhmbpf8a65n06pmppv-kscreenlocker-5.5.5/lib/libKScreenLocker.so.5
#15 0x00007fbd633b877a in QMetaObject::activate(QObject*, int, int, void**) () from /nix/store/35kbn3ap7ypmzbvn0y64lip3vp96ijnf-qtbase-5.5.1/lib/libQt5Core.so.5
#16 0x00007fbd6233e911 in KIdleTime::timeoutReached(int) () from /nix/store/zxw5xa3shxvq508c125ss2fqwf2yb1zn-kidletime-5.19.0/lib/libKF5IdleTime.so.5
#17 0x00007fbd6233fb20 in KIdleTimePrivate::_k_timeoutReached(int) () from /nix/store/zxw5xa3shxvq508c125ss2fqwf2yb1zn-kidletime-5.19.0/lib/libKF5IdleTime.so.5
#18 0x00007fbd633b8dde in QMetaObject::activate(QObject*, int, int, void**) () from /nix/store/35kbn3ap7ypmzbvn0y64lip3vp96ijnf-qtbase-5.5.1/lib/libQt5Core.so.5
#19 0x00007fbd62342461 in AbstractSystemPoller::timeoutReached(int) () from /nix/store/zxw5xa3shxvq508c125ss2fqwf2yb1zn-kidletime-5.19.0/lib/libKF5IdleTime.so.5
#20 0x00007fbd4efaa2fa in XSyncBasedPoller::xcbEvent(xcb_generic_event_t*) () from /nix/store/zxw5xa3shxvq508c125ss2fqwf2yb1zn-kidletime-5.19.0/lib/qt5/plugins/kf5/org.kde.kidletime.platforms/KF5IdleTimeXcbPlugin0.so
#21 0x00007fbd4efaa57e in XSyncBasedPollerHelper::nativeEventFilter(QByteArray const&, void*, long*) () from /nix/store/zxw5xa3shxvq508c125ss2fqwf2yb1zn-kidletime-5.19.0/lib/qt5/plugins/kf5/org.kde.kidletime.platforms/KF5IdleTimeXcbPlugin0.so
#22 0x00007fbd63386c90 in QAbstractEventDispatcher::filterNativeEvent(QByteArray const&, void*, long*) () from /nix/store/35kbn3ap7ypmzbvn0y64lip3vp96ijnf-qtbase-5.5.1/lib/libQt5Core.so.5
#23 0x00007fbd51489955 in QXcbConnection::handleXcbEvent(xcb_generic_event_t*) () from /nix/store/35kbn3ap7ypmzbvn0y64lip3vp96ijnf-qtbase-5.5.1/lib/libQt5XcbQpa.so.5
#24 0x00007fbd5148ba0b in QXcbConnection::processXcbEvents() () from /nix/store/35kbn3ap7ypmzbvn0y64lip3vp96ijnf-qtbase-5.5.1/lib/libQt5XcbQpa.so.5
#25 0x00007fbd633b9a52 in QObject::event(QEvent*) () from /nix/store/35kbn3ap7ypmzbvn0y64lip3vp96ijnf-qtbase-5.5.1/lib/libQt5Core.so.5
#26 0x00007fbd63d1f41c in QApplicationPrivate::notify_helper(QObject*, QEvent*) () from /nix/store/35kbn3ap7ypmzbvn0y64lip3vp96ijnf-qtbase-5.5.1/lib/libQt5Widgets.so.5
#27 0x00007fbd63d24590 in QApplication::notify(QObject*, QEvent*) () from /nix/store/35kbn3ap7ypmzbvn0y64lip3vp96ijnf-qtbase-5.5.1/lib/libQt5Widgets.so.5
#28 0x00007fbd63389ec3 in QCoreApplication::notifyInternal(QObject*, QEvent*) () from /nix/store/35kbn3ap7ypmzbvn0y64lip3vp96ijnf-qtbase-5.5.1/lib/libQt5Core.so.5
#29 0x00007fbd6338c133 in QCoreApplicationPrivate::sendPostedEvents(QObject*, int, QThreadData*) () from /nix/store/35kbn3ap7ypmzbvn0y64lip3vp96ijnf-qtbase-5.5.1/lib/libQt5Core.so.5
#30 0x00007fbd633e0153 in ?? () from /nix/store/35kbn3ap7ypmzbvn0y64lip3vp96ijnf-qtbase-5.5.1/lib/libQt5Core.so.5
#31 0x00007fbd5c2e8b2d in g_main_context_dispatch () from /nix/store/h4pnadn5a1fzb5zdcpr6jxkrd7y91nmx-glib-2.46.2/lib/libglib-2.0.so.0
#32 0x00007fbd5c2e8dd8 in g_main_context_iterate.isra () from /nix/store/h4pnadn5a1fzb5zdcpr6jxkrd7y91nmx-glib-2.46.2/lib/libglib-2.0.so.0
#33 0x00007fbd5c2e8e7c in g_main_context_iteration () from /nix/store/h4pnadn5a1fzb5zdcpr6jxkrd7y91nmx-glib-2.46.2/lib/libglib-2.0.so.0
#34 0x00007fbd633e0547 in QEventDispatcherGlib::processEvents(QFlags<QEventLoop::ProcessEventsFlag>) () from /nix/store/35kbn3ap7ypmzbvn0y64lip3vp96ijnf-qtbase-5.5.1/lib/libQt5Core.so.5
#35 0x00007fbd63387a62 in QEventLoop::exec(QFlags<QEventLoop::ProcessEventsFlag>) () from /nix/store/35kbn3ap7ypmzbvn0y64lip3vp96ijnf-qtbase-5.5.1/lib/libQt5Core.so.5
#36 0x00007fbd6338f97d in QCoreApplication::exec() () from /nix/store/35kbn3ap7ypmzbvn0y64lip3vp96ijnf-qtbase-5.5.1/lib/libQt5Core.so.5
#37 0x00007fbd6af65d4e in kdemain () from /nix/store/r8ihx9dw2hl852jwhp8i1ls0dflc5l7j-plasma-workspace-5.5.5.2/lib/libkdeinit5_ksmserver.so
#38 0x00007fbd62566985 in __libc_start_main () from /nix/store/pv9sza1cf2kpawck7wbwdnhlip5h57lg-glibc-2.23/lib/libc.so.6
#39 0x0000000000401729 in _start ()
```
After this crash happens, everything seems to be functioning until I close drkonqi, then I will be logged out. But this is expected looking at the startkde script.
