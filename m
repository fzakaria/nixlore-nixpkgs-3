From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add nix-run and myEnvRun
Date: Fri, 27 Sep 2013 15:02:18 +0000
Message-ID: <1019.c25251436@nixpkgs.nixlore.dev>
In-Reply-To: <1019@nixpkgs.nixlore.dev>
References: <1019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1019#issuecomment-25251436
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the idea of adding nix-run. It's a good way to run programs you just need once (like openssl to generate an ssl certificate) without cluttering your profile (via nix-env) or the filesystem (nix-build, `result` symlink).
