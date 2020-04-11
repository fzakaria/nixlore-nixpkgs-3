From: "adamse" <adamse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC does not compile on pkgsMusl after the ld.gold change
Date: Sat, 11 Apr 2020 10:17:40 +0000
Message-ID: <84670.c612385893@nixpkgs.nixlore.dev>
In-Reply-To: <84670@nixpkgs.nixlore.dev>
References: <84670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84670#issuecomment-612385893
X-GitHub-Login: adamse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2, that was indeed the other suggestion I meant above. 

For the PIE solution, wouldn't that mean all Haskell programs built by this GHC would have to be PIE too or we'd have to use a different linker when using GHC?
