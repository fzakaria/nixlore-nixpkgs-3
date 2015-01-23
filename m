From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Better documentation for python.buildEnv / virtualenv
Date: Fri, 23 Jan 2015 03:27:34 +0000
Message-ID: <5623.c71142461@nixpkgs.nixlore.dev>
In-Reply-To: <5623@nixpkgs.nixlore.dev>
References: <5623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5623#issuecomment-71142461
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At first glance, I thought `myEnvFun` added features not found in `nix-shell` (aside from producing a binary that drops you a in a shell), but now I see that `nix-shell` does pretty much everything as expected. I'm of the opinion that `myEnvFun` should be deprecated, unless there's some special feature I'm not aware of.
