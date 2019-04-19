From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvm for windows cross compiler
Date: Fri, 19 Apr 2019 09:37:21 +0000
Message-ID: <59865.c484828943@nixpkgs.nixlore.dev>
In-Reply-To: <59865@nixpkgs.nixlore.dev>
References: <59865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59865#issuecomment-484828943
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can just use the NCG for windows cross compilation. We (iohk) are in fact cross compiling to windows successfully using nix. 
I invite you to check out GitHub.com/input-output-hk/haskell.nix

NB: i would advise not to use the LLVM backend on x86_64. (See the GHC Release Notes)
