From: "nalbyuites" <nalbyuites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smlnj: 110.79 -> 110.84
Date: Wed, 28 Nov 2018 01:35:56 +0000
Message-ID: <50489.c442284973@nixpkgs.nixlore.dev>
In-Reply-To: <50489@nixpkgs.nixlore.dev>
References: <50489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50489#issuecomment-442284973
X-GitHub-Login: nalbyuites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 My bad. I realized that I could do `nix-build -A manticore` on my branch locally and I was [able to reproduce](https://gist.github.com/nalbyuites/c85c82f6827a0e722e1a21613a70f010#file-manticore_build-fail_smlnj-110_84-txt) the build failure. Looking into it.
