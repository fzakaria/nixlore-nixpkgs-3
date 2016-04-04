From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Instructions to install in home dir result in 404 Not Found
Date: Mon, 04 Apr 2016 20:39:54 +0000
Message-ID: <14450.c205484010@nixpkgs.nixlore.dev>
In-Reply-To: <14450@nixpkgs.nixlore.dev>
References: <14450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14450#issuecomment-205484010
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See, this is why I think the wiki going down was a good thing. The instructions are a bit unclear, you're supposed to go to hydra and find the latest nix build,not enter the command verbatim.

The _sane_ way to do this, however, is

```
$ curl https://nixos.org/nix/install | sh
```

Granted, it's not quite the same, because it installs into `/nix` and not the homedir, but it gives you a single-user nix experience with minimal input.

Given that the wiki is going away, I'm not sure it's even worth updating this page, but I suppose you can do so if you're motivated.
