From: "johbo" <johbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pelican: Fix hash, disable broken tests
Date: Sun, 13 Mar 2016 11:33:21 +0000
Message-ID: <12983.c195939573@nixpkgs.nixlore.dev>
In-Reply-To: <12983@nixpkgs.nixlore.dev>
References: <12983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12983#issuecomment-195939573
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried a different URL and saw consistent hashes:

```
# Command
 nix-prefetch-zip --hash-type sha256 https://github.com/pycurl/pycurl/archive/REL_7_43_0.tar.gz

# Darwin
hash is 0dq7mp4vq1mvw7c9ccpjnx2nsqqj0b2ai9zj7hw6jmk5iswdssjr

# NixOS
hash is 0dq7mp4vq1mvw7c9ccpjnx2nsqqj0b2ai9zj7hw6jmk5iswdssjr
```
