From: "KentJames" <KentJames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python36.pkgs.simplejson build fails on macOS
Date: Sun, 28 May 2017 09:21:36 +0000
Message-ID: <26171.c304502611@nixpkgs.nixlore.dev>
In-Reply-To: <26171@nixpkgs.nixlore.dev>
References: <26171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26171#issuecomment-304502611
X-GitHub-Login: KentJames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did, and unfortunately it doesn't work :( 

Looks like this might be an upstream issue for SimpleJson on Darwin? Which is a major pain in ass if it is. 

I think cython has a dodgy unit test on darwin too, and you are able to run a hook that pulls the wrong result out and subs a dummy one in to get it to finish and build successfully. Unfortunately that is way beyond my knowledge of nix.
