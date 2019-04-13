From: "BilalReffas" <BilalReffas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC generates link-time warnings on Darwin with LLVM/clang 4.0.0
Date: Sat, 13 Apr 2019 19:15:11 +0000
Message-ID: <25139.c482868706@nixpkgs.nixlore.dev>
In-Reply-To: <25139@nixpkgs.nixlore.dev>
References: <25139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25139#issuecomment-482868706
X-GitHub-Login: BilalReffas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you are using macOS then just uninstall the old ghc version and update ghc. 
You can use `uninstall-hs` for removing old versions.
