From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can not build stack projects that depend on hpack projects
Date: Tue, 14 Apr 2020 08:29:38 +0000
Message-ID: <84820.c613301395@nixpkgs.nixlore.dev>
In-Reply-To: <84820@nixpkgs.nixlore.dev>
References: <84820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84820#issuecomment-613301395
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'd love to but I have no idea how.
`hackage-packages.nix` states `/* hackage-packages.nix is an auto-generated file -- DO NOT EDIT! */
` but doesn't explain how i _should_ generate it and from what, and how I then pin specific versions with it

Edit: found it https://github.com/NixOS/cabal2nix/tree/master/hackage2nix
