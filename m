From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pkgs.pkgsStatic.pkgsLLVM.hello` != `pkgs.pkgsLLVM.pkgsStatic.hello`
Date: Sun, 20 Dec 2026 01:02:11 +0000
Message-ID: <434755.c7877920334@nixpkgs.nixlore.dev>
In-Reply-To: <434755@nixpkgs.nixlore.dev>
References: <434755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434755#issuecomment-7877920334
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened #604876 to address this by keeping the selected compiler and linker when switching to musl. Both orderings now produce the same `hello` derivation
