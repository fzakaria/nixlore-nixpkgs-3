From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Better documentation for python.buildEnv / virtualenv
Date: Fri, 27 Nov 2015 12:45:26 +0000
Message-ID: <5623.c160132358@nixpkgs.nixlore.dev>
In-Reply-To: <5623@nixpkgs.nixlore.dev>
References: <5623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5623#issuecomment-160132358
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm writing a [Python on Nix tutorial](https://github.com/FRidh/python-on-nix/blob/master/tutorial.md) and obviously I want to have up to date info there.

At the time of writing I included `myEnvFun`, even though it is not supported. What I like about `myEnvFun` though is that you are able to define your environments together in your `config.nix`, although it is a pity you still need to install them imperatively. I guess we're all looking forward to declarative user profiles (https://github.com/NixOS/nixpkgs/pull/9250/) :-) But I might remove `myEnvFun` or simply mention that it is not supported.

Anyway, if you like to help writing, please join. It is just a Markdown file, so there shouldn't be any barrier.
