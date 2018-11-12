From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hmmer: 3.1b2 -> 3.2.1
Date: Mon, 12 Nov 2018 21:33:31 +0000
Message-ID: <50284.c438036013@nixpkgs.nixlore.dev>
In-Reply-To: <50284@nixpkgs.nixlore.dev>
References: <50284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50284#issuecomment-438036013
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50284&attempt_id=335c8fa5-38c1-4260-a006-652f4c7026cd)

Attempted: hmmer

Partial log (click to expand)
```
checking whether more special flags are required for pthreads... no
checking for PTHREAD_PRIO_INHERIT... yes
checking whether gcc can compile our Altivec/VMX code... no
checking whether gcc can compile our SSE code... no
configure: ::::::::::--- no vector instruction set ---::::::::::
configure: HMMER3 requires SSE or VMX vector instructions.
configure: Supported platforms are x86 (Intel/AMD) and PowerPC.
configure: error: No supported vectorization found for your machine.
builder for '/nix/store/mcg6gmhqlhys3wl8b5i6w94bq5mhdw9x-hmmer-3.2.1.drv' failed with exit code 1
error: build of '/nix/store/mcg6gmhqlhys3wl8b5i6w94bq5mhdw9x-hmmer-3.2.1.drv' failed
```
