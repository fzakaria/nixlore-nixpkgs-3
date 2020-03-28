From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "luaPackages.luv: 1.30.0-0 -> 1.34.1-1"
Date: Sat, 28 Mar 2020 14:53:54 +0000
Message-ID: <83532.c605457858@nixpkgs.nixlore.dev>
In-Reply-To: <83532@nixpkgs.nixlore.dev>
References: <83532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83532#issuecomment-605457858
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference the darwin build worked fine with luarocks-3.3.1 + luv-1.34.1-1 (even without your changes). So once #80528 is resolved we just have to make sure to update both.
