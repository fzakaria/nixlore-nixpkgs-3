From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ycmd fails to work with Atom you-complete-me plugin due to wrapper script
Date: Thu, 07 Apr 2016 19:37:09 +0000
Message-ID: <14349.c207060409@nixpkgs.nixlore.dev>
In-Reply-To: <14349@nixpkgs.nixlore.dev>
References: <14349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14349#issuecomment-207060409
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heh, we've got ourselves a nice case of polyglotitist here. I have no idea why the nix script is calling a bash script `.py`, that just seems plane wrong. In the spirit of hacks-on-hacks, I'd trick atom/yo into using a no-op "exec args" script as the "python interpreter"/
