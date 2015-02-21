From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SHA hash incorrect for ghcjs-boot
Date: Sat, 21 Feb 2015 18:36:43 +0000
Message-ID: <6143.c75385465@nixpkgs.nixlore.dev>
In-Reply-To: <6143@nixpkgs.nixlore.dev>
References: <6143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6143#issuecomment-75385465
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The old Haskell code is going to be removed from Nixpkgs, eventually; at latest when we switch to GHC 7.10.x because it doesn't support that compiler. Personally, I wouldn't bother trying to support it.
