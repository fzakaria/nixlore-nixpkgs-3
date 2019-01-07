From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix futhark build on Darwin
Date: Mon, 07 Jan 2019 11:14:18 +0000
Message-ID: <53523.c451902421@nixpkgs.nixlore.dev>
In-Reply-To: <53523@nixpkgs.nixlore.dev>
References: <53523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53523#issuecomment-451902421
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. The following runs successfully on my Mac Book Pro:

```
$(nix-build -A haskellPackages.futhark)/bin/futhark --version
Futhark 0.8.1
git: UNKNOWN @ UNKNOWN (UNKNOWN)
Copyright (C) DIKU, University of Copenhagen, released under the ISC license.
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.
```
