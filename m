From: "ben0x539" <ben0x539@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: evolution can't load settings/accounts
Date: Sat, 25 Mar 2017 19:49:13 +0000
Message-ID: <24333.c289235108@nixpkgs.nixlore.dev>
In-Reply-To: <24333@nixpkgs.nixlore.dev>
References: <24333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24333#issuecomment-289235108
X-GitHub-Login: ben0x539
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem goes away with

    services.dbus.packages = [ pkgs.gnome3.dconf ];

I haven't figured out how to achieve that sort of thing on a per-user basis.
