From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide ghcHEAD which is actually closer to HEAD
Date: Sat, 03 May 2014 05:23:27 +0000
Message-ID: <2428.c42096830@nixpkgs.nixlore.dev>
In-Reply-To: <2428@nixpkgs.nixlore.dev>
References: <2428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2428#issuecomment-42096830
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What problem does that solve? I already know where we can get the sources, my time is now spent figuring out why the hell they won't compile properly on NixOS. 

At this moment I'm suspecting that trying to use the default GHC 7.4.2 binary to compile 7.9 is the problem here so I'm investigating using 7.8.2 to bootstrap instead.
