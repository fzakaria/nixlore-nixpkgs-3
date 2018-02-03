From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] idris: fix modules
Date: Sat, 03 Feb 2018 18:51:42 +0000
Message-ID: <33069.c362844470@nixpkgs.nixlore.dev>
In-Reply-To: <33069@nixpkgs.nixlore.dev>
References: <33069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33069#issuecomment-362844470
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your command doesn't work for me.

I then tried `nix-shell -p idrisPackages.lightyear` which works fine for me locally. 

87636ac3115920c71415f47ba6390031b01884d8git 

You can see that the platforms attribute is set in `meta` in `lightyear.nix`.
