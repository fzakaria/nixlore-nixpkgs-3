From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] scroll: init at 1.12.21
Date: Thu, 24 Dec 2026 13:36:29 +0000
Message-ID: <544657.rc5046756114@nixpkgs.nixlore.dev>
In-Reply-To: <544657.patch.05cd813c9787@nixpkgs.nixlore.dev>
References: <544657@nixpkgs.nixlore.dev> <544657.patch.05cd813c9787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544657#discussion_r5046756114
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224133629.i7YghwZoM36e2A6IS5qshTKvf8jl-GKTzJys05CrVtw@z>

> diff --git a/pkgs/by-name/sc/scroll-unwrapped/package.nix b/pkgs/by-name/sc/scroll-unwrapped/package.nix

Hello, I am interested in seeing this in nixpkgs, and I can help with the review

So far, looking at your flake, I do not see any issues. Also, the json_c memory leak [seems to be patched in nixpkgs](https://github.com/NixOS/nixpkgs/blob/23bf3288d87fd6d46b0f2ef6e7050b770839f5d6/pkgs/by-name/js/json_c/package.nix#L21-L27)

Could you please update this PR?
