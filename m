From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pelican: Fix hash, disable broken tests
Date: Sat, 12 Mar 2016 23:19:31 +0000
Message-ID: <12983.c195827230@nixpkgs.nixlore.dev>
In-Reply-To: <12983@nixpkgs.nixlore.dev>
References: <12983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12983#issuecomment-195827230
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hash does not appear to need fixing:

```
$ nix-prefetch-zip --hash-type sha256 https://github.com/getpelican/pelican/archive/3.6.3.tar.gz                                                                             
hash is 1k572anw39rws67mvxl2w6y93y8w8q5smnwc0dd2gnnr16cc2vsh
path is /nix/store/vh1gf1rbzp39maij12k9247p3m7qsqjb-3.6.3.tar.gz
```

I have built pelican for both python27 and python35. I think this can be closed.
