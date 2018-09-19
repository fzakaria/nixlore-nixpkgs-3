From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] jetbrains.editors: 2018-09-18
Date: Wed, 19 Sep 2018 12:45:10 +0000
Message-ID: <46866.c422788560@nixpkgs.nixlore.dev>
In-Reply-To: <46866@nixpkgs.nixlore.dev>
References: <46866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46866#issuecomment-422788560
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you start idea-ultimate?

```console
$ idea-ultimate
Picked up _JAVA_OPTIONS: -Dawt.useSystemAAFontSettings=lcd -Dswing.defaultlaf=com.sun.java.swing.plaf.gtk.GTKLookAndFeel
Start Failed: Internal error. Please report to http://jb.gg/ide/critical-startup-errors
java.lang.NoClassDefFoundError: com/intellij/openapi/application/PathManager
        at com.intellij.ide.Bootstrap.main(Bootstrap.java:17)
        at com.intellij.idea.Main.main(Main.java:61)
Caused by: java.lang.ClassNotFoundException: com.intellij.openapi.application.PathManager
        at java.net.URLClassLoader.findClass(URLClassLoader.java:381)
        at java.lang.ClassLoader.loadClass(ClassLoader.java:424)
        at sun.misc.Launcher$AppClassLoader.loadClass(Launcher.java:331)
        at java.lang.ClassLoader.loadClass(ClassLoader.java:357)
        ... 2 more
```
