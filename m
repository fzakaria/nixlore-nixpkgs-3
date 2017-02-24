From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove myEnvFun
Date: Fri, 24 Feb 2017 15:18:10 +0000
Message-ID: <18315.c282316704@nixpkgs.nixlore.dev>
In-Reply-To: <18315@nixpkgs.nixlore.dev>
References: <18315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18315#issuecomment-282316704
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar How do you tie that to the build process for the entire system?

I have a local server with Hydra. I want the configuration of all my machines (including laptop, server and others) to build in my Hydra server at the same time, including all my programming environments.

With `myEnvFun` it's very simple - I just add my programming environments (one for each programming language) to `environment.systemPackages` and that's the end of it.

If I have a bunch of `default.nix` files scattered all over my filesystem, wouldn't it be more difficult to keep track of them and include them in my system configuration so that I can send it to my Hydra instance? I'm not even sure how I could accomplish that reliably.
