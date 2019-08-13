From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rivalcfg: init at 3.6.0
Date: Tue, 13 Aug 2019 21:42:02 +0000
Message-ID: <66534.c521020429@nixpkgs.nixlore.dev>
In-Reply-To: <66534@nixpkgs.nixlore.dev>
References: <66534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66534#issuecomment-521020429
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would also consolidate your commits as so:
```
maintainers: add ornxka # only the maintainer entry
rivalcfg: init at 3.6.0        # python package, and entry in all-packages.nix
nixos/programs/rivalcfg: init #nixos related changes
```

I'm not super familiar with doing nixos modules, but seems more "correct"

cc @Infinisil for his nixos knowledge and a review :)
