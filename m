From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sundials: 4.1.0 -> 5.0.0
Date: Sat, 14 Dec 2019 06:48:48 +0000
Message-ID: <74988.c565689809@nixpkgs.nixlore.dev>
In-Reply-To: <74988@nixpkgs.nixlore.dev>
References: <74988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74988#issuecomment-565689809
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> scikits-odes 2.5.0 was released, which should work with sundials 4.1.
> 
> There were plans on removing `pkgs/development/libraries/sundials/3.x.nix`, meaning this would bump sundials for scikits-odes, too.
> @idontgetoutmuch did you check if scikits-odes builds with sundials 5.x, too?

Yes it builds but they seem to have released

```
https://computing.llnl.gov/projects/sundials/download/sundials-5.0.0-dev.2.tar.gz
https://computing.llnl.gov/projects/sundials/download/sundials-5.0.0-dev.1.tar.gz
https://computing.llnl.gov/projects/sundials/download/sundials-5.0.0-dev.0.tar.gz
```

I validated `dev.2`. I can submit a PR to `nixpkgs` for `sundials` but should we wait until they release a final version? TBH it's not much work so I'll submit a PR which can be rejected if people want to wait.
