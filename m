From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cutlass: fix CMake 4.5 FindCUDAToolkit alias regression
Date: Mon, 28 Dec 2026 12:27:42 +0000
Message-ID: <603108.c8150213256@nixpkgs.nixlore.dev>
In-Reply-To: <603108@nixpkgs.nixlore.dev>
References: <603108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603108#issuecomment-8150213256
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`master` now has cmake 4.5.1 which fixes the issue. However, this fix is still relevant for `release-26.11`. Can you retarget this PR to it please?
