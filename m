From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update openssl to 1.0.1o
Date: Tue, 16 Jun 2015 14:40:16 +0000
Message-ID: <8354.c112452875@nixpkgs.nixlore.dev>
In-Reply-To: <8354@nixpkgs.nixlore.dev>
References: <8354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8354#issuecomment-112452875
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DamienCassou, commits that cause a massive number of rebuilds ought to go through `staging`. If you change a package that belongs to `stdenv`, for instance, then the patch shouldn't be merged to `master` directly.
