From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc 2.27 breaks locale support
Date: Wed, 27 Jun 2018 06:24:58 +0000
Message-ID: <38991.c400556928@nixpkgs.nixlore.dev>
In-Reply-To: <38991@nixpkgs.nixlore.dev>
References: <38991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38991#issuecomment-400556928
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am using NixOS, and even for me this is painful.

I think the reason is that I use stable channel for my system, however I still use nixpkgs git repository instead of NIX_PATH when managing individual `default.nix` files I manage to have a consistent set of packages independent of the system.

It would be cool to have either of those:

* Revert the change
* Apply the change to NixOS stable
* Add both versions to nixpkgs and allow overriding it. I think this is a good option user-experience wise, but I don't know how feasible it is.
