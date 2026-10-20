From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ceph: add riscv64-linux support
Date: Tue, 20 Oct 2026 07:47:26 +0000
Message-ID: <560645.rc4322630821@nixpkgs.nixlore.dev>
In-Reply-To: <560645.rc4196201965@nixpkgs.nixlore.dev>
References: <560645@nixpkgs.nixlore.dev> <560645.rc4196201965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560645#discussion_r4322630821
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261020074726.55gmsilkTn64KmUN5x1Veqh23UeUvYSSGrn79a6htQc@z>

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -407,6 +407,7 @@ in
>    );
>    ceph-single-node-bluestore = runTestOn [
>      "aarch64-linux"
> +    "riscv64-linux"

Hi,

Yes, this is a first, but riscv64 is capable of it.
Hence my decision to enable it.

Best Regard
