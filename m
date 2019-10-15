From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iwd: 0.20 -> 0.22
Date: Tue, 15 Oct 2019 21:14:32 +0000
Message-ID: <70993.c542407859@nixpkgs.nixlore.dev>
In-Reply-To: <70993@nixpkgs.nixlore.dev>
References: <70993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70993#issuecomment-542407859
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you mean https://github.com/NixOS/nixpkgs/pull/68147? It shouldn't hurt to backport this too, given it's behind a config flag - `iwd` is still somewhat experimental, but people enabling should know that, so fine for me.
