From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spectral: v2019-03-03 -> v2019-08-15
Date: Sat, 14 Sep 2019 10:37:38 +0000
Message-ID: <65354.c531469283@nixpkgs.nixlore.dev>
In-Reply-To: <65354@nixpkgs.nixlore.dev>
References: <65354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65354#issuecomment-531469283
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lboklin I'm looking at this now, but I'm a bit confused, this is what's in `pkgs/top-level/all-packages.nix`:

```
qtkeychain = callPackage ../development/libraries/qtkeychain {
  withQt5 = true;                                                               
};                  
```

So I don't see why the change you suggested would be necessary or have any effect?
