From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patsy: init at 0.3.0
Date: Fri, 07 Aug 2015 19:39:40 +0000
Message-ID: <8635.c128806377@nixpkgs.nixlore.dev>
In-Reply-To: <8635@nixpkgs.nixlore.dev>
References: <8635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8635#issuecomment-128806377
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally I got it. 

To open a shell with a package based on a local copy of nixpkgs, 
`nix-shell -I nixpkgs=/path/to/nixpkgs -p python34Packages.newpackage python34Packages.pandas`
