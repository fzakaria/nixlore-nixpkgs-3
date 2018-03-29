From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package "codesign" on Darwin
Date: Thu, 29 Mar 2018 22:32:46 +0000
Message-ID: <37838.c377392704@nixpkgs.nixlore.dev>
In-Reply-To: <37838@nixpkgs.nixlore.dev>
References: <37838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37838#issuecomment-377392704
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made a wip commit for codesigning based on the security wrapper module from nixos. But it does this on every rebuild and signing depends on an interactive password prompt.

https://github.com/LnL7/nix-darwin/commit/a008b2e8fdbda6220a73ee6255aa9008a5604b9d
