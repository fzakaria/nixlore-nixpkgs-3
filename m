From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] default.nix: More thoroughly explain the macOS upgrade process
Date: Thu, 06 Sep 2018 21:12:37 +0000
Message-ID: <46207.r153122823@nixpkgs.nixlore.dev>
In-Reply-To: <46207@nixpkgs.nixlore.dev>
References: <46207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46207#pullrequestreview-153122823
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if we should make this part conditional based on builtins.currentSystem.
