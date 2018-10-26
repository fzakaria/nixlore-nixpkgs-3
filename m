From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Graphical applications do not use Ubuntu's gtk theme correctly
Date: Fri, 26 Oct 2018 10:54:10 +0000
Message-ID: <24006.c433369711@nixpkgs.nixlore.dev>
In-Reply-To: <24006@nixpkgs.nixlore.dev>
References: <24006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24006#issuecomment-433369711
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another log with a couple of new messages:
```
Gtk-Message: 10:21:46.538: Failed to load module "overlay-scrollbar"
Gtk-Message: 10:21:46.546: Failed to load module "atk-bridge"
Gtk-Message: 10:21:46.546: Failed to load module "unity-gtk-module"

(quartus:14678): Gtk-WARNING **: 10:21:46.555: Unable to locate theme engine in module_path: "murrine",

<repeated many times>

(quartus:14678): Gtk-WARNING **: 10:21:46.558: Unable to locate theme engine in module_path: "murrine",
Gtk-Message: 10:21:46.558: Failed to load module "canberra-gtk-module"
```
