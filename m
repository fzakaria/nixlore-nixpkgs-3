From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove myEnvFun
Date: Fri, 20 Jul 2018 19:22:14 +0000
Message-ID: <18315.c406702719@nixpkgs.nixlore.dev>
In-Reply-To: <18315@nixpkgs.nixlore.dev>
References: <18315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18315#issuecomment-406702719
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I have no problems with `nix-shell` being a special-purpose tool. My problem lies with suggesting that a tool which does work, `myEnvFun`, should be removed, and I should be using `nix-shell` for purposes it clearly wasn't intended for. This happens in the `#nixos` channel too, where the answer to so many questions has been "just use `nix-shell`". That makes it sound like it's not actually a special purpose tool.

If it is special purpose, and we want to deprecate `myEnvFun`, then let's make a new tool that combines their functionality.
