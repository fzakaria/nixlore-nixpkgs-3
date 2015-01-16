From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add package xbrightness
Date: Fri, 16 Jan 2015 09:32:37 +0000
Message-ID: <5801.c70228789@nixpkgs.nixlore.dev>
In-Reply-To: <5801@nixpkgs.nixlore.dev>
References: <5801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5801#issuecomment-70228789
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should try and be a little more helpful when people are sending their first pull request, especially as we have good documentation on this :) 

We have a phase of `stdenv.mkDerivation` called [`configurePhase`](http://nixos.org/releases/nixpkgs/nixpkgs-15.05pre55774.b6f8d1f/manual/#idm140351253493472). As mentioned in the fourth paragraph [here](http://nixos.org/releases/nixpkgs/nixpkgs-15.05pre55774.b6f8d1f/manual/#idm140351253930688).

Other than that, once we've dropped the customer builder this looks good to me.
