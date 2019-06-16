From: "joakim1999" <joakim1999@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: build with meson
Date: Sun, 16 Jun 2019 14:10:00 +0000
Message-ID: <56199.c502455763@nixpkgs.nixlore.dev>
In-Reply-To: <56199@nixpkgs.nixlore.dev>
References: <56199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56199#issuecomment-502455763
X-GitHub-Login: joakim1999
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible to upgrade LLVM to version 8? I know that some LLVM 7.x.x versions has caused issues for DXVK (wine D3D to vulkan layer) and I've seen mesa 19 being paired well with LLVM 8. There is already an LLVM override for this package so one can simply change a single line in the all-packages.nix I think.
