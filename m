From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-testing-drm-next: init at 5.5-2019-11-27
Date: Sat, 30 Nov 2019 07:51:24 +0000
Message-ID: <74717.c559922310@nixpkgs.nixlore.dev>
In-Reply-To: <74717@nixpkgs.nixlore.dev>
References: <74717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74717#issuecomment-559922310
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not a fan of having many testing kernels in nixpkgs. When testing new out-of-tree kernel modules with `nix-review`, I constantly get breakages from `linux-testing.nix`, `linux-libre.nix`. I honestly don't want to have yet another kernel target that breaks...
