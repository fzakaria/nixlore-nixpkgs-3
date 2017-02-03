From: "k0001" <k0001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell: fix amazonka package suite dependencies
Date: Fri, 03 Feb 2017 15:11:53 +0000
Message-ID: <22143.c277271744@nixpkgs.nixlore.dev>
In-Reply-To: <22143@nixpkgs.nixlore.dev>
References: <22143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22143#issuecomment-277271744
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teh that doesn't seem to be where the `_1_4_5` versions are coming from. 

@peti do you know how the `amazonka*_1_4_5` entries are ending up in `hackage-packages.nix`, and where I should make the relevant changes so as to solve the issue in question?
