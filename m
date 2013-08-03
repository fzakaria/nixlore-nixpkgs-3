From: "chaoflow" <chaoflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: append paths from PYTHON<VERSION>PATH env var to sys.path
Date: Sat, 03 Aug 2013 13:25:01 +0000
Message-ID: <792.c22054860@nixpkgs.nixlore.dev>
In-Reply-To: <792@nixpkgs.nixlore.dev>
References: <792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/792#issuecomment-22054860
X-GitHub-Login: chaoflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor: `nix-env -iA nixos.pkgs.python` does not pull in `recursivePthLoader` for me. In what way do you see it to be impure?

I have ipython installed in multiple isolated profiles and don't want any of these to see my user profile or any other profiles.

What do you think about my shell alias proposal?
