From: "memberbetty" <memberbetty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bpython depends on which
Date: Wed, 13 Mar 2019 15:28:33 +0000
Message-ID: <56941.c472472302@nixpkgs.nixlore.dev>
In-Reply-To: <56941@nixpkgs.nixlore.dev>
References: <56941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56941#issuecomment-472472302
X-GitHub-Login: memberbetty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Linux it should have `xclip` in its dependencies. Otherwise `--pure` is still going to fail. 

The whole point of being able to run something via `nix-shell --pure` is that *all* dependencies are in, and if you have to know about random run-time dependencies that are not obvious, some advantages are nullified.
