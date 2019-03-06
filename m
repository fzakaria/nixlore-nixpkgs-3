From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Hydra Failures: 19.03 edition
Date: Wed, 06 Mar 2019 19:29:18 +0000
Message-ID: <56826.c470243160@nixpkgs.nixlore.dev>
In-Reply-To: <56826@nixpkgs.nixlore.dev>
References: <56826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56826#issuecomment-470243160
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a question about the redmine module test failing on aarch64-linux.

This page https://hydra.nixos.org/build/90107281#tabs-summary says that redmine fails to build because of /nix/store/im16qskqk7zsy10jbzp1nbxisif1imx8-ghc-8.6.3-doc, /nix/store/03zzd1kka7fk5nddgy6hwcz2z6rh4kws-ghc-8.6.3

My question is: why is ghc not listed under the "still failing" tab https://hydra.nixos.org/eval/1508182#tabs-still-fail here? What am I missing?

Thanks for any help!
