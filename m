From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bash aliases set through module aren't escaped
Date: Sun, 24 Jun 2018 23:42:39 +0000
Message-ID: <16973.c399798394@nixpkgs.nixlore.dev>
In-Reply-To: <16973@nixpkgs.nixlore.dev>
References: <16973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16973#issuecomment-399798394
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot to add the `nix-info -m` output for the system on which I reproduced the issue, which is as follows:
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.48, NixOS, 18.09pre143771.a8c71037e04 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
