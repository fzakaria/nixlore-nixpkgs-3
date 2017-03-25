From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm crash on unstable
Date: Sat, 25 Mar 2017 19:59:05 +0000
Message-ID: <24172.c289235631@nixpkgs.nixlore.dev>
In-Reply-To: <24172@nixpkgs.nixlore.dev>
References: <24172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24172#issuecomment-289235631
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem exists with gdm / sddm but not with lightdm / slim?

What do you mean with gnome3 session? Your log fragment states it cannot find gnome3 window manager, which is supposed to happen. There is no window manager called gnome3.
For gnome, the session type ($sessionType in /nix/store/...-xsession, the script that caused above output) should be "gnome3-none".
