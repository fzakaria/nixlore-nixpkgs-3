From: "mbrock" <mbrock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Tue, 14 Nov 2017 18:34:34 +0000
Message-ID: <31150.c344354190@nixpkgs.nixlore.dev>
In-Reply-To: <31150@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#issuecomment-344354190
X-GitHub-Login: mbrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@P-E-Meunier Really awesome, thanks! The future is here!

It seems to work great. One remaining question for me: when I run `carnix` with the source as `./.` then I get a Nix file specifying those absolute source paths, but I would prefer to have the source specified as (in my case) `fetchFromGitHub`.

I think I should override the `src` parameters when I import the Nix file into my system, but I'm not sure how to do this. But I'll keep trying and if you have any tips I'll be grateful. :)
