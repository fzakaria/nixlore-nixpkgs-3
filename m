From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build profiling libraries in 'haskellPackages' by default?
Date: Wed, 01 Feb 2017 13:10:42 +0000
Message-ID: <22340.c276653396@nixpkgs.nixlore.dev>
In-Reply-To: <22340@nixpkgs.nixlore.dev>
References: <22340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22340#issuecomment-276653396
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm in two minds about this:

At LumiGuide we use option 1. We care about small closure sizes since some of our machines are connected to the internet through mobile links with limited bandwidth.

Although option 2 would be simpler and thus more user friendly which IMHO weighs more heavily than our specific requirements.

So for me it's a +0.1 for option 2 and I hope https://github.com/NixOS/nixpkgs/issues/4504 will make progress.
