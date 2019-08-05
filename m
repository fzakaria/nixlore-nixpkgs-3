From: "thedavidmeister" <thedavidmeister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: epson es-60W scanner support
Date: Mon, 05 Aug 2019 00:47:00 +0000
Message-ID: <64985.c518050879@nixpkgs.nixlore.dev>
In-Reply-To: <64985@nixpkgs.nixlore.dev>
References: <64985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64985#issuecomment-518050879
X-GitHub-Login: thedavidmeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[thedavidmeister@nixos:~/nixpkgs]$ utsushi 

(utsushi-scan-gtkmm:10417): Gtk-WARNING **: 10:45:26.683: Unable to locate theme engine in module_path: "adwaita",

(utsushi-scan-gtkmm:10417): Gtk-WARNING **: 10:45:26.687: Unable to locate theme engine in module_path: "adwaita",
sh: convert: command not found

[thedavidmeister@nixos:~/nixpkgs]$ xsane

(xsane:10456): Gtk-WARNING **: 10:45:54.486: Unable to locate theme engine in module_path: "adwaita",

(xsane:10456): Gtk-WARNING **: 10:45:54.489: Unable to locate theme engine in module_path: "adwaita",
sh: convert: command not found
```

looks like everything dies if i don't provide `imagemagick`

the symptoms are always different in the GUI but this `convert` error appears on the cli

@symphorien
