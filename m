From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1: Do not allow missing kernel modules in initrd
Date: Wed, 13 Jan 2021 12:16:37 +0000
Message-ID: <78430.c759411067@nixpkgs.nixlore.dev>
In-Reply-To: <78430@nixpkgs.nixlore.dev>
References: <78430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78430#issuecomment-759411067
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the comment from @delroth and the `nixos.iso_minimal.aarch64-linux` failure that blocks nixos-unstable (#109252) I suggest that we revert this change until we have at least fixed the defaults in Nixpkgs that are architecture dependent (and we should think about the issues that @delroth pointed out too. i.e. personal configurations and other stuff outside of Nixpkgs).
