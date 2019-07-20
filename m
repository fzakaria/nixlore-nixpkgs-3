From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.caffe: fix caffe python bindings
Date: Sat, 20 Jul 2019 11:17:03 +0000
Message-ID: <63324.c513459051@nixpkgs.nixlore.dev>
In-Reply-To: <63324@nixpkgs.nixlore.dev>
References: <63324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63324#issuecomment-513459051
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tested locally with
```
$ nix run -f . "(import ./. {}).python3.withPackages(ps: with ps; [ caffe])" --command python3 -c "import caffe"
```
Python 2 builds, there is just an unrelated collision.
