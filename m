From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Go builders build in parallel even if you don't ask for parallel builds
Date: Wed, 02 Feb 2022 02:23:59 +0000
Message-ID: <30140.c1027513985@nixpkgs.nixlore.dev>
In-Reply-To: <30140@nixpkgs.nixlore.dev>
References: <30140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30140#issuecomment-1027513985
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`NIX_BUILD_CORES` and `enableParallelBuilding` are respected in `buildGo{Module,Package}`.
