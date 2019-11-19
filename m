From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alex: drop patch
Date: Tue, 19 Nov 2019 00:34:39 +0000
Message-ID: <73693.c555275861@nixpkgs.nixlore.dev>
In-Reply-To: <73693@nixpkgs.nixlore.dev>
References: <73693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73693#issuecomment-555275861
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've confirmed that this fixed the alex build, so I'm merging in.

@peti I'm merging this in even though it is to the `master` branch (and not `haskell-updates`) because it is only touching ghc881 stuff, so I don't think it should affect running things like `hackage2nix`.  If I am incorrect in this assumption, please let me know.
