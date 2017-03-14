From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libs: make splitString also split last separator
Date: Tue, 14 Mar 2017 20:27:33 +0000
Message-ID: <23851.c286549082@nixpkgs.nixlore.dev>
In-Reply-To: <23851@nixpkgs.nixlore.dev>
References: <23851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23851#issuecomment-286549082
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm : I've just pushed a commit filling in lib/tests.nix, is that what you meant? (checked it worked by using `nix-instantiate --eval --strict --show-trace lib/tests.nix`, found by git grep'ing for "tests.nix", it seems to work) Or is it more tests like the ones @vcunat exposed [here](https://github.com/NixOS/nixpkgs/issues/23681#issuecomment-285534808) that you're speaking about?
