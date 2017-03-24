From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm crash on unstable
Date: Fri, 24 Mar 2017 12:25:07 +0000
Message-ID: <24172.c289009337@nixpkgs.nixlore.dev>
In-Reply-To: <24172@nixpkgs.nixlore.dev>
References: <24172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24172#issuecomment-289009337
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the tests I get

```
machine# [   30.319299] xsession[990]: Failure: Module initialization failed
machine# [   30.519484] xsession[990]: /nix/store/sc8q8s8ldmi2w0x86m2nznahpizx4wab-xsession: Window manager 'gnome3' not found.
```

On my hardware:
```
Mar 25 12:35:23 host gdm-launch-environment][1039]: GdmSessionWorker: child (pid:1115) done (signal:1)
Mar 25 12:35:23 host gdm-launch-environment][1039]: GdmSessionWorker: uninitializing PAM
Mar 25 12:35:23 host gdm-launch-environment][1039]: GdmSessionWorker: state NONE
Mar 25 12:35:23 host org.gnome.Shell.desktop[1263]: could not connect to wayland server
Mar 25 12:35:23 host org.gnome.Shell.desktop[1263]: (EE)
Mar 25 12:35:23 host org.gnome.Shell.desktop[1263]: Fatal server error:
Mar 25 12:35:23 host org.gnome.Shell.desktop[1263]: (EE) Couldn't add screen
Mar 25 12:35:23 host org.gnome.Shell.desktop[1263]: (EE)
```

cc @groxxda @lethalman
