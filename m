From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diskrsync: add ssh to PATH
Date: Wed, 28 Mar 2018 18:58:51 +0000
Message-ID: <37969.c376998501@nixpkgs.nixlore.dev>
In-Reply-To: <37969@nixpkgs.nixlore.dev>
References: <37969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37969#issuecomment-376998501
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well this is weird.. I tried prePatch phase but `ls $out` gives:
```
drwxr-xr-x 3 nixbld nixbld 4096 Mar 28 18:55 share
```

So there is no `$out/bin`, so I have no idea where `.../bin/diskrsync` should be located at this point of the build process...
