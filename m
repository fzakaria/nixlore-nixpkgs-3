From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] sourcehut/update-4
Date: Mon, 30 Dec 2019 06:24:58 +0000
Message-ID: <76677.r336987767@nixpkgs.nixlore.dev>
In-Reply-To: <76677@nixpkgs.nixlore.dev>
References: <76677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76677#pullrequestreview-336987767
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-review fails on NixOS:
```
builder for '/nix/store/p3kl7qfmzjc7s7plfr8pj5bh3cva2m9f-python3.7-srht-0.54.4.drv' failed with exit code 1; last 10 log lines:
  adding 'srht-0.54.4.dist-info/RECORD'
  removing build/bdist.linux-x86_64/wheel
  Finished executing setuptoolsBuildPhase
  installing
  Executing pipInstallPhase
  /build/core.sr.ht/dist /build/core.sr.ht
  Processing ./srht-0.54.4-py3-none-any.whl
  Requirement already satisfied: pgpy in /nix/store/plp8hjsrlrjs2ky2vz1qdj4sn0crxbh6-python3.7-pgpy-0.5.2/lib/python3.7/site-packages (from srht==0.54.4) (0.5.1)
  ERROR: Could not find a version that satisfies the requirement flask-login (from srht==0.54.4) (from versions: none)
  ERROR: No matching distribution found for flask-login (from srht==0.54.4)
```
