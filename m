From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: 262.2 -> 263
Date: Sun, 29 Nov 2026 19:48:03 +0000
Message-ID: <594575.c7261565476@nixpkgs.nixlore.dev>
In-Reply-To: <594575@nixpkgs.nixlore.dev>
References: <594575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594575#issuecomment-7261565476
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261129194803.L4eRya1wI2gsbdFAWXSbwsjmAG8iM8r6IerL9bA3j4s@z>

> If it's not too much work I would appreciate it if `strictDeps = true;` could be introduced as well. 

I think that should be done in a separate PR, at least because we can then handle any possible issues before dealing with possible 263 issues. Maybe I can add it to [my systemd PR](https://github.com/NixOS/nixpkgs/pull/594846)?
