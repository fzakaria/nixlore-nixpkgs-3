From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-containers: Add support for custom nixpkgs argument
Date: Sun, 19 Apr 2020 22:44:49 +0000
Message-ID: <85570.r396069999@nixpkgs.nixlore.dev>
In-Reply-To: <85570@nixpkgs.nixlore.dev>
References: <85570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85570#pullrequestreview-396069999
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, this seems like a useful addition to me.

Apart from the comments below there are two more things:

* You should add the VM-test to `nixos/tests/all-tests.nix` to make sure it's built by Hydra.
* Would it make sense to add sth. similar to imperative `nixos-container`s?
