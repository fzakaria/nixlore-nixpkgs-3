From: "grische" <grische@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: nofail option breaks remounting changed filesystems
Date: Mon, 08 Apr 2019 18:31:04 +0000
Message-ID: <31260.c480950841@nixpkgs.nixlore.dev>
In-Reply-To: <31260@nixpkgs.nixlore.dev>
References: <31260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31260#issuecomment-480950841
X-GitHub-Login: grische
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bts I am unable to reproduce the above issue with current NixOS.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.87, NixOS, 18.09.git.d56ec49 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
