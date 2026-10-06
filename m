From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ceph: add riscv64-linux support
Date: Tue, 06 Oct 2026 14:01:07 +0000
Message-ID: <560645.rc4196201965@nixpkgs.nixlore.dev>
In-Reply-To: <560645.patch.3993e620fdb2@nixpkgs.nixlore.dev>
References: <560645@nixpkgs.nixlore.dev> <560645.patch.3993e620fdb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560645#discussion_r4196201965
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261006140107.t_hfLlXHaLBFTkDBWXWI6rPpTAjPp3wYgjuZJtKmV6g@z>

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -407,6 +407,7 @@ in
>    );
>    ceph-single-node-bluestore = runTestOn [
>      "aarch64-linux"
> +    "riscv64-linux"

I don't see a precedent for any tests in *nixos/tests* specifying that they are running on RISC-V, which seems to match that (AFAIK) there are no RISC-V runners for h.n.o.
I'm not opposed to it, but I'd like someone familiar with this to chime in if possible.
