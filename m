From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] GNOME 3.16
Date: Sat, 18 Apr 2015 18:55:22 +0000
Message-ID: <7357.c94191131@nixpkgs.nixlore.dev>
In-Reply-To: <7357@nixpkgs.nixlore.dev>
References: <7357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7357#issuecomment-94191131
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I've tried nm-applet with xfce, it shows vboxnet0. It's no more a lot of interfaces, but I guess that's because we don't spawn a lot of interfaces like before. @aszlig I don't remember, maybe you can help, what's the reason we had a lot of vboxnet interfaces? Would this still be the case anyhow?

Other thing: lightdm seems broken with gnome 3.16, or don't know if it's glib 2.44 which breaks it, it seems to encounter some assertions when dealing with dbus/gvariant. I'd rather fix it once everything is merged, can't fix everything at once. I hope people can switch from lightdm to slim temporarily :(
