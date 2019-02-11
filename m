From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cmake is outdated
Date: Mon, 11 Feb 2019 18:41:45 +0000
Message-ID: <55060.c462444176@nixpkgs.nixlore.dev>
In-Reply-To: <55060@nixpkgs.nixlore.dev>
References: <55060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55060#issuecomment-462444176
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I don't mind bumping #54836 to 3.13.4. I'm primarily interested in fixing my libtorch build on nixos, but I can't yet confirm that everything builds correctly on 3.13 (in fact I'm getting the same error as referenced before when moving back to Ubuntu with an updated cmake). I'm doing some rebuilds this week and I'll doublecheck bumping to the latest current cmake (since I have everything set up already).~~

Obviously, it makes sense to bump to 3.13.4 in nixpkgs since it's the most current stable release. I got sidetracked on my own problems, apologies!
