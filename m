From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xserver: add option to install custom xkb layouts
Date: Sat, 17 Aug 2019 14:30:43 +0000
Message-ID: <47764.c522242187@nixpkgs.nixlore.dev>
In-Reply-To: <47764@nixpkgs.nixlore.dev>
References: <47764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47764#issuecomment-522242187
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The result of localectl... 
```
[root@nixos:~]# localectl
   System Locale: LANG=ro_RO.UTF-8
       VC Keymap: es
      X11 Layout: esrodk,es,dk,ro
       X11 Model: pc104
     X11 Options: terminate:ctrl_alt_bksp

```

I'll get back when I build with `i18n.consoleUseXkbConfig = true;`

Another thing... it is really needed to build all the gnome packages from source when using `services.xserver.extraLayouts` ?
