From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Impossible to build expat
Date: Fri, 08 Nov 2019 10:23:42 +0000
Message-ID: <71075.c551529244@nixpkgs.nixlore.dev>
In-Reply-To: <71075@nixpkgs.nixlore.dev>
References: <71075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71075#issuecomment-551529244
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the patch itself was in the binary cache
```
these paths will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/y90p1vnkkmk24svdwfbc5kh4rdiv5si9-CVE-2019-15903.patch
copying path '/nix/store/y90p1vnkkmk24svdwfbc5kh4rdiv5si9-CVE-2019-15903.patch' from 'https://cache.nixos.org'...
```

I assume you use a different `/nix/store` location or something else that's preventing you from substituting the patch.
