From: "doyougnu" <doyougnu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dropbox-cli refuses to sync
Date: Sun, 01 Apr 2018 16:45:43 +0000
Message-ID: <35303.c377799671@nixpkgs.nixlore.dev>
In-Reply-To: <35303@nixpkgs.nixlore.dev>
References: <35303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35303#issuecomment-377799671
X-GitHub-Login: doyougnu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue here:
```
doyougnu@Voltron ~> neofetch
          ::::.    ':::::     ::::'           doyougnu@Voltron
          ':::::    ':::::.  ::::'            ----------------
            :::::     '::::.:::::             OS: NixOS 17.09.3205.12512f25e9e (Hummingbird) x86_64
      .......:::::..... ::::::::              Kernel: 4.9.86
     ::::::::::::::::::. ::::::    ::::.      Uptime: 23 hours, 34 mins
    ::::::::::::::::::::: :::::.  .::::'      Packages: 1233
           .....           ::::' :::::'       Shell: fish 2.6.0
          :::::            '::' :::::'        Resolution: 1200x1920, 1920x1080
 ........:::::               ' :::::::::::.   DE: KDE
:::::::::::::                 :::::::::::::   Theme: Breeze Dark [KDE]
 ::::::::::: ..              :::::            Icons: Breeze-dark [KDE]
     .::::: .:::            :::::             Terminal: konsole
    .:::::  :::::          '''''    .....     Terminal Font: Source Code Pro 10
    :::::   ':::::.  ......:::::::::::::'     CPU: AMD FX-8350 (8) @ 4.334GHz
     :::     ::::::. ':::::::::::::::::'      Memory: 2570MiB / 15967MiB
            .:::::::: ':::::::::: 
           .::::''::::.     '::::.                                    
          .::::'   ::::.     '::::. 
         .::::      ::::      '::::. 
```

Dropbox status output:
```
doyougnu@Voltron ~> dropbox status
dropbox: locating interpreter
dropbox: logging to /tmp/dropbox-antifreeze-xqqs7d
dropbox: initializing
dropbox: running python 2.7.11
dropbox: setting program path '/home/doyougnu/.dropbox-dist/dropbox-lnx.x86_64-38.4.27/dropbox'
dropbox: setting home path '/home/doyougnu/.dropbox-dist/dropbox-lnx.x86_64-38.4.27'
dropbox: setting python path '/home/doyougnu/.dropbox-dist/dropbox-lnx.x86_64-38.4.27:/home/doyougnu/.dropbox-dist/dropbox-lnx.x86_64-38.4.27/python-packages-27.zip'
dropbox: python initialized
dropbox: running dropbox
dropbox: setting args
dropbox: applying overrides
dropbox: running main script
dropbox: load fq extension '/home/doyougnu/.dropbox-dist/dropbox-lnx.x86_64-38.4.27/cryptography.hazmat.bindings._constant_time.so'
dropbox: load fq extension '/home/doyougnu/.dropbox-dist/dropbox-lnx.x86_64-38.4.27/cryptography.hazmat.bindings._openssl.so'
dropbox: load fq extension '/home/doyougnu/.dropbox-dist/dropbox-lnx.x86_64-38.4.27/cryptography.hazmat.bindings._padding.so'
dropbox: load fq extension '/home/doyougnu/.dropbox-dist/dropbox-lnx.x86_64-38.4.27/psutil._psutil_linux.so'
dropbox: load fq extension '/home/doyougnu/.dropbox-dist/dropbox-lnx.x86_64-38.4.27/psutil._psutil_posix.so'
dropbox: load fq extension '/home/doyougnu/.dropbox-dist/dropbox-lnx.x86_64-38.4.27/linuxffi.pthread._linuxffi_pthread.so'
dropbox: load fq extension '/home/doyougnu/.dropbox-dist/dropbox-lnx.x86_64-38.4.27/tornado.speedups.so'
dropbox: load fq extension '/home/doyougnu/.dropbox-dist/dropbox-lnx.x86_64-38.4.27/cpuid.compiled._cpuid.so'
dropbox: load fq extension '/home/doyougnu/.dropbox-dist/dropbox-lnx.x86_64-38.4.27/linuxffi.resolv.compiled._linuxffi_resolv.so'
dropbox: load fq extension '/home/doyougnu/.dropbox-dist/dropbox-lnx.x86_64-38.4.27/posixffi.libc._posixffi_libc.so'
dropbox: load fq extension '/home/doyougnu/.dropbox-dist/dropbox-lnx.x86_64-38.4.27/librsyncffi.compiled._librsyncffi.so'
dropbox: load fq extension '/home/doyougnu/.dropbox-dist/dropbox-lnx.x86_64-38.4.27/linuxffi.sys.compiled._linuxffi_sys.so'
dropbox: load fq extension '/home/doyougnu/.dropbox-dist/dropbox-lnx.x86_64-38.4.27/PyQt5.QtWebKit.so'
dropbox: load fq extension '/home/doyougnu/.dropbox-dist/dropbox-lnx.x86_64-38.4.27/PyQt5.QtCore.so'
dropbox: load fq extension '/home/doyougnu/.dropbox-dist/dropbox-lnx.x86_64-38.4.27/PyQt5.QtNetwork.so'
dropbox: load fq extension '/home/doyougnu/.dropbox-dist/dropbox-lnx.x86_64-38.4.27/PyQt5.QtGui.so'
dropbox: load fq extension '/home/doyougnu/.dropbox-dist/dropbox-lnx.x86_64-38.4.27/PyQt5.QtWebKitWidgets.so'
dropbox: load fq extension '/home/doyougnu/.dropbox-dist/dropbox-lnx.x86_64-38.4.27/PyQt5.QtWidgets.so'
dropbox: load fq extension '/home/doyougnu/.dropbox-dist/dropbox-lnx.x86_64-38.4.27/PyQt5.QtPrintSupport.so'
dropbox: load fq extension '/home/doyougnu/.dropbox-dist/dropbox-lnx.x86_64-38.4.27/PyQt5.QtDBus.so'
```

and an empty ~/Dropbox folder:
```
doyougnu@Voltron ~> ls Dropbox/
doyougnu@Voltron ~> 
```
