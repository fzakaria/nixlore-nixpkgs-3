From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build rustc{Beta,Unstable} on Hydra?
Date: Thu, 24 Nov 2016 17:40:59 +0000
Message-ID: <18111.c262823788@nixpkgs.nixlore.dev>
In-Reply-To: <18111@nixpkgs.nixlore.dev>
References: <18111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18111#issuecomment-262823788
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Look Kenny, I get that you don't have time to maintain this. I will take over the maintenance of Rust, I have financial incentives to keep this up and running and stable as possible.

There is a patch that is ready to fix this right now. Shall we say that myself and a few other people take over the maintenance of Rust on nixpkgs please?

We're doing a whole bunch right now from stripping out cargo in Fractalide to developing something called `nixcrates` which basically reads crates.io-index and writes nix expressions to a repo called nix-crates.io-index, thus allowing us to get rid of the cognitive dissonance that exists between cargo and nix, and allowing fractalide users to directly interact with rust src using nix. There is a whole bunch of stuff going on and really it's becoming hard interacting with Rust on nixpkgs. It would be very helpful if you allowed us to take over please.
