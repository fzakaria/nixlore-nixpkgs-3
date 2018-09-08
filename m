From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Manual: document the canonical files in `/nix-support`
Date: Sat, 08 Sep 2018 03:12:12 +0000
Message-ID: <46141.c419608414@nixpkgs.nixlore.dev>
In-Reply-To: <46141@nixpkgs.nixlore.dev>
References: <46141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46141#issuecomment-419608414
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So:

- ```propagated-user-env-packages``` and ```setup-hook``` are handled in Nix
- ```propagated-build-inputs```, ```propagated-native-build-inputs```, and ```propagated-target-target-deps``` are handled in Nixpkgs

It looks like the ```/nix-support.patch``` is a bug? I'd be interested what package has that.
