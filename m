From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2026-12-12
Date: Mon, 14 Dec 2026 18:09:05 +0000
Message-ID: <601400.c7709042232@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400#issuecomment-7709042232
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214180905.f73ZF8JTAn1_KHLu7Cptj0sy_x_r7_Pho5bFCDoT9zI@z>

- [x] `python3Packages.python-discovery` fails on darwin
  https://hydra.nixos.org/build/357316327#tabs-buildsteps
  It got updated since the last success: https://github.com/NixOS/nixpkgs/commit/e928d991eea21f2edb70af6265f64e2be898146a
  Report says ~4.3k jobs get blocked by this.
  Maintainers: @GaetanLepage
