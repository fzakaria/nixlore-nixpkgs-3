From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.praw: 6.0.0 -> 6.3.1
Date: Thu, 04 Jul 2019 13:09:58 +0000
Message-ID: <64277.c508477127@nixpkgs.nixlore.dev>
In-Reply-To: <64277@nixpkgs.nixlore.dev>
References: <64277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64277#issuecomment-508477127
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think so, those packages build fine on this branch

```
[06:07:01] jon@jon-desktop /home/jon/projects/nixpkgs (update-praw)
$ nix-build default.nix -A pythonPackages.pyarrow
/nix/store/cfszq8jl26zfwq8vz72s7m7qms020s7c-python2.7-pyarrow-0.13.0
[06:07:13] jon@jon-desktop /home/jon/projects/nixpkgs (update-praw)
$ nix-build default.nix -A python3Packages.pyarrow
/nix/store/xbrinh75ch73b36cdjyfz2771bbfl6qw-python3.7-pyarrow-0.13.0
```
