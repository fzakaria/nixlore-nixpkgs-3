From: "grantwwu" <grantwwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix #27757: Make Deluge only available under Python 2
Date: Sat, 05 Aug 2017 22:05:22 +0000
Message-ID: <27972.c320472908@nixpkgs.nixlore.dev>
In-Reply-To: <27972@nixpkgs.nixlore.dev>
References: <27972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27972#issuecomment-320472908
X-GitHub-Login: grantwwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rvl I saw that you were the maintainer of Sonata, which also seems to be a Gtk application.

Have you ever encountered errors looking like this?
`deluge:31543): Gtk-WARNING **: Unable to locate theme engine in module_path: "adwaita",`

I tried to emulate Sonata's .nix but it still happens with it.
