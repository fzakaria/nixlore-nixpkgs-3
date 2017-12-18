From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xfce: dragging .desktop entries from applications menu to desktop results in "Untrusted application launcher" error
Date: Mon, 18 Dec 2017 12:27:14 +0000
Message-ID: <17399.c352412091@nixpkgs.nixlore.dev>
In-Reply-To: <17399@nixpkgs.nixlore.dev>
References: <17399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17399#issuecomment-352412091
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce this issue:

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.5, NixOS, 18.03.git.ab1d2a5 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"overlay, nixos-18.03pre122666.afe9649210c"`
 - channels(chronos): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

I've tried drag and dropping Mousepad to desktop and then running it, and it works. This issue has been opened a while ago, is this still a problem in 17.09 or unstable?
