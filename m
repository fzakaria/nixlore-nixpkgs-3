From: "Taeradan" <Taeradan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Matrix-Synapse seems to not build (fails in running tests) on unstable
Date: Tue, 02 Jan 2018 13:06:34 +0000
Message-ID: <32729.c354762643@nixpkgs.nixlore.dev>
In-Reply-To: <32729@nixpkgs.nixlore.dev>
References: <32729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32729#issuecomment-354762643
X-GitHub-Login: Taeradan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am facing the same issue, with :

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.65, NixOS, 18.03pre121925.3eccd0b11d1 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-18.03pre123588.ade98dc442e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
