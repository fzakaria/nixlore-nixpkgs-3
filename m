From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Add erlang modules
Date: Sat, 12 Dec 2015 15:51:48 +0000
Message-ID: <11651.c164162657@nixpkgs.nixlore.dev>
In-Reply-To: <11651@nixpkgs.nixlore.dev>
References: <11651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11651#issuecomment-164162657
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti i, thank you for taking a look. I've tested it with the following command and it worked for me:

$ nix-build ~/code/erl/nixpkgs/ -v -A erlangPackages 2>&1 | ix
http://ix.io/mLs

How can i test it on Hydra? Do I need to set up my own Hydra for that?
