From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.curtsies: fix build
Date: Fri, 23 Feb 2018 17:19:26 +0000
Message-ID: <35394.c368076630@nixpkgs.nixlore.dev>
In-Reply-To: <35394@nixpkgs.nixlore.dev>
References: <35394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35394#issuecomment-368076630
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It still fails for me on master (54371a78f4677f89b2b2a08f566d9ff41151d315).
```
builder for '/nix/store/x68zd6k4031mwhllk0pmkp9a0r5mvqi4-python3.6-curtsies-0.3.0.drv' failed with exit code 1; last 10 log lines:
  adding 'curtsies-0.3.0.dist-info/top_level.txt'
  adding 'curtsies-0.3.0.dist-info/WHEEL'
  adding 'curtsies-0.3.0.dist-info/METADATA'
  adding 'curtsies-0.3.0.dist-info/RECORD'
  installing
  /build/curtsies-0.3.0/dist /build/curtsies-0.3.0
  Processing ./curtsies-0.3.0-py2.py3-none-any.whl
  Collecting typing (from curtsies==0.3.0)
    Could not find a version that satisfies the requirement typing (from curtsies==0.3.0) (from versions: )
  No matching distribution found for typing (from curtsies==0.3.0)
[0 built (1 failed)]
error: build of '/nix/store/x68zd6k4031mwhllk0pmkp9a0r5mvqi4-python3.6-curtsies-0.3.0.drv' failed
```
