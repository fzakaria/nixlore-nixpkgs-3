From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spectre-meltdown-checker: 0.31 -> 0.32
Date: Mon, 22 Jan 2018 00:30:53 +0000
Message-ID: <34106.c359296243@nixpkgs.nixlore.dev>
In-Reply-To: <34106@nixpkgs.nixlore.dev>
References: <34106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34106#issuecomment-359296243
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's showing vulnerable for variants 1 and 2, running latest unstable, with latest kernel.  Is this expected?

nix-info -m:
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.14, NixOS, 18.03pre125953.5402412b972 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.12dtz5869_f8d9aed`
 - channels(will): `"allvm, unstable-18.03pre125130.3a763b91963"`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
