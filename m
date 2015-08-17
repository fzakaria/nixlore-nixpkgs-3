From: "thenonameguy" <thenonameguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bundler_HEAD: hash problems due to #8567
Date: Mon, 17 Aug 2015 09:04:44 +0000
Message-ID: <9005.c131737236@nixpkgs.nixlore.dev>
In-Reply-To: <9005@nixpkgs.nixlore.dev>
References: <9005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9005#issuecomment-131737236
X-GitHub-Login: thenonameguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the heads-up @vcunat!

EDIT: Still does not work :(

```
output path ‘/nix/store/60ima6a5lr9m3giyhq8q488xgkbhzi1w-bundler-a2343c9’ should have r:sha256 hash ‘1vzm21fc37w89psxfk2fzi64zyb3gyhzr9smd6jk2r2kvgp6d38b’, instead has ‘1p7kzhmicfljy9n7nq3qh6lvrsckiq76ddypf6s55gfh1l98z4k9’
building path(s) ‘/nix/store/bvfnrvlpr52ds96gxnczm30ri8mdzspd-gemset.rb’
cannot build derivation ‘/nix/store/576w7wlaalv54viqvapspn9lfbgisqg5-ruby-2.1.3-p0-bundler-2015-01-11.drv’: 1 dependencies couldn't be built
```

I did a `nix-channel --update`, anything else needs to be done to successfully compile?
