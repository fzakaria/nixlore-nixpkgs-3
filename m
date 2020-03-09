From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux depends on utillinux
Date: Mon, 09 Mar 2020 06:47:32 +0000
Message-ID: <65363.c596356882@nixpkgs.nixlore.dev>
In-Reply-To: <65363@nixpkgs.nixlore.dev>
References: <65363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65363#issuecomment-596356882
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pstn `util-linux` is under `System utilities` in docs instead of `Kernel compilation`. The derivation is to build the kernel image only.

I tried kernel 4.19 and 5.4, they are both built well without `util-linux`.
Since kernel 4.19 is the earliest version later than 4.15 in current nixos-unstable,
I'm not sure if it is really a dependency, for now.
