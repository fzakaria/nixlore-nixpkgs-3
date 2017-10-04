From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Rust 1.20.0
Date: Wed, 04 Oct 2017 21:33:11 +0000
Message-ID: <30088.c334295990@nixpkgs.nixlore.dev>
In-Reply-To: <30088@nixpkgs.nixlore.dev>
References: <30088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30088#issuecomment-334295990
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that we should remove the nightly builds. However there's an alias for [`rustNightly`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/aliases.nix#L133) that causes an evaluation error.
