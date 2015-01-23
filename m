From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Better documentation for python.buildEnv / virtualenv
Date: Fri, 23 Jan 2015 08:41:32 +0000
Message-ID: <5623.c71163037@nixpkgs.nixlore.dev>
In-Reply-To: <5623@nixpkgs.nixlore.dev>
References: <5623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5623#issuecomment-71163037
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You even left out one option :D ... Since nixos-containers were added,
I've moved from using myEnvFun to using nixos-containers entirely. I
do python web development, so this suits me really well. I work on
fairly big projects which need to compile a lot of c modules and can
easily take more than 30 minutes to build from scratch, so having a
persistent environment is vital for me. Hopefully some day we'll have
the tools to conveniently package these things in nix which will make
things much easier.

## 

NixOS: The Purely Functional Linux Distribution
http://nixos.org
