From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtk: search immodules.cache in $NIX_PROFILE
Date: Sat, 16 Apr 2016 04:37:39 +0000
Message-ID: <14568.c210734132@nixpkgs.nixlore.dev>
In-Reply-To: <14568@nixpkgs.nixlore.dev>
References: <14568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14568#issuecomment-210734132
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to see if I'm reading this right:

I have:

```
$ echo $NIX_PROFILES
/run/current-system/sw /nix/var/nix/profiles/default /home/cstrahan/.nix-profile
```

So this would takes the last `$path` such that `$path/etc/gtk-$version/immodules.cache` exists?
