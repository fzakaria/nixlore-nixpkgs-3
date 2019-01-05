From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ovito is broken [no Qt]
Date: Sat, 05 Jan 2019 15:40:42 +0000
Message-ID: <53421.c451665600@nixpkgs.nixlore.dev>
In-Reply-To: <53421@nixpkgs.nixlore.dev>
References: <53421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53421#issuecomment-451665600
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@HaoZeke thank you for raising this issue. I was the one that packaged ovito for nixpkgs https://github.com/NixOS/nixpkgs/pull/46846.

I wish that ovito was built on hydra but it was stated that it takes too long to builld. Hopefully this changes with enough people voicing that they need the package. 

I could not reproduce the issue that you had meaning that it most likely is the issue stated above with qt.

```
nix-shell -p ovito
```
I ran on commit `eebd1a9263716a04689a37b6537e50801d376b5e` from 1 day ago
