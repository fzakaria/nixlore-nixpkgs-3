From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Emacs all the icons fonts
Date: Sun, 02 Oct 2016 07:44:04 +0000
Message-ID: <19152.c250958678@nixpkgs.nixlore.dev>
In-Reply-To: <19152@nixpkgs.nixlore.dev>
References: <19152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19152#issuecomment-250958678
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DamienCassou: it's possible to use something like `pkgs.makeFontsConf` and `wrapProgram --set FONTCONFIG_FILE`, though it will probably need some work for it to load the system default and only extend it by some font dirs (and even more to e.g. cover the case of user setting her own `$FONTCONFIG_FILE`).
