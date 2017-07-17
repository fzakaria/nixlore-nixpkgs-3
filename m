From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm_4: Fix debugVersion
Date: Mon, 17 Jul 2017 06:06:58 +0000
Message-ID: <26429.c315674221@nixpkgs.nixlore.dev>
In-Reply-To: <26429@nixpkgs.nixlore.dev>
References: <26429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26429#issuecomment-315674221
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 this shouldn't lead to a mass rebuild, as the derivation is the same as long as `debugVersion` isn't set

/cc @NixOS/darwin-maintainers for testing
