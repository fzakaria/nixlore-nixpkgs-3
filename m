From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve device-tree overlay support
Date: Fri, 25 Sep 2020 11:32:20 +0000
Message-ID: <79370.c698878807@nixpkgs.nixlore.dev>
In-Reply-To: <79370@nixpkgs.nixlore.dev>
References: <79370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79370#issuecomment-698878807
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also have a aarch64-linux cross-compilation in progress via binfmt

It finished, and it works: `spidev` and `spi_bcm2835` are loaded and `/dev/spi0.{0,1}` exists. There is some differences between the  expessions used for the binfmt build vis-a-vis the `nixpkgs.crossSystem.system = "aarch64-linux"` one. I'll dig them up if you need them.
