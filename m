From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross Compiling Haskell to Windows
Date: Tue, 24 Mar 2026 05:22:05 +0000
Message-ID: <36200.c4115478508@nixpkgs.nixlore.dev>
In-Reply-To: <36200@nixpkgs.nixlore.dev>
References: <36200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36200#issuecomment-4115478508
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As of [#479902](https://github.com/NixOS/nixpkgs/pull/479902) we have some TH support for cross compiling to windows. Mostly only `pkgsCross.mingw-ucrt-x86_64` works right now and for less packages than, say, aarch64-linux cross, due to some zlib/split_sections issues.
> 
> Do we close this or keep it for tracking more specific issues than 'cannot cross compile' ?

From someone from the windows team, I would say keep this open still as it might be useful to compile to native windows (`x86_64-windows`).
