From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs: added gimp development version
Date: Sat, 10 Jan 2015 14:02:55 +0000
Message-ID: <5647.c69456797@nixpkgs.nixlore.dev>
In-Reply-To: <5647@nixpkgs.nixlore.dev>
References: <5647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5647#issuecomment-69456797
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flosse: I compared gimp expressions git.nix and 2.8.nix. So, you need to add a one-liner preConfigure and a couple of extra packages to buildInputs (autoconf etc.). Other than that, the expressions look the same. I don't see why that couldn't be a local expression using overrideDerivation. Then you could update your package at will! No need to wait for PR to be merged, channel to be updated etc.

Allright, enough of my opinions on this matter :-)
