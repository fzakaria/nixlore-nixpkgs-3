From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] WIP: rewrite hardening in plain nix
Date: Fri, 14 Oct 2016 13:32:42 +0000
Message-ID: <19512.c253799718@nixpkgs.nixlore.dev>
In-Reply-To: <19512@nixpkgs.nixlore.dev>
References: <19512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19512#issuecomment-253799718
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to keep supporting `"all"` for backwards compatibility right now, but a nice interface improvement we can get is also supporting `hardeningEnable = true` and `hardeningDisable = true`, instead of using `"all"` as a sentinel.

Edit: this could also be `hardeningEnable = true` and `hardeningEnable = false`, and not supporting a boolean value for `hardeningDisable`.
