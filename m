From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use patchelfUnstable in chromium/plugins.nix
Date: Mon, 22 Jan 2018 01:53:20 +0000
Message-ID: <29640.c359304086@nixpkgs.nixlore.dev>
In-Reply-To: <29640@nixpkgs.nixlore.dev>
References: <29640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29640#issuecomment-359304086
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've committed this in https://github.com/NixOS/nixpkgs/commit/7b062dc57ae54bc2573fd7ef1465ea390646c577, but marked chromium with `enableWideVine` as broken: https://github.com/NixOS/nixpkgs/commit/6b77189b802a10785cb3aaea7f1b2f5e203d9d01

Please discuss breakage in https://github.com/NixOS/nixpkgs/issues/34123
