From: "mbbx6spp" <mbbx6spp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oraclejdk8jce oraclejre8jce: add JCE versions JDK8 & JRE8
Date: Thu, 20 Aug 2015 12:51:28 +0000
Message-ID: <9361.c132997611@nixpkgs.nixlore.dev>
In-Reply-To: <9361@nixpkgs.nixlore.dev>
References: <9361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9361#issuecomment-132997611
X-GitHub-Login: mbbx6spp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build failure is not related to this patch:
https://travis-ci.org/NixOS/nixpkgs/builds/76407132#L138

```
error: while querying the derivation named ‘meshlab-1.3.3’:

while evaluating the attribute ‘patches’ of the derivation ‘meshlab-1.3.3’ at /home/travis/.nox/nixpkgs/pkgs/applications/graphics/meshlab/default.nix:4:3:

getting attributes of path ‘/home/travis/.nox/nixpkgs/pkgs/applications/graphics/meshlab/include-unistd.diff’: No such file or directory
```

I will investigate if there are any pending fixes for this already.
