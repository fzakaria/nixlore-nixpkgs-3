From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make my maintainer handle match my github username
Date: Tue, 12 Sep 2017 08:27:08 +0000
Message-ID: <29263.c328780553@nixpkgs.nixlore.dev>
In-Reply-To: <29263@nixpkgs.nixlore.dev>
References: <29263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29263#issuecomment-328780553
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please also update the following files:

```console
$ ag jpbernardy
pkgs/development/libraries/science/math/cudnn/8.0-6.0/default.nix
38:    maintainers = with maintainers; [ jpbernardy ];
pkgs/development/python-modules/bz2file/default.nix
23:    maintainers = with lib.maintainers; [ jpbernardy ];
pkgs/development/python-modules/tensorflow/default.nix
122:    maintainers = with maintainers; [ jpbernardy ];
pkgs/development/python-modules/gensim/default.nix
41:    maintainers = with lib.maintainers; [ jpbernardy ];
pkgs/development/python-modules/smart_open/default.nix
26:    maintainers = with lib.maintainers; [ jpbernardy ];
pkgs/development/python-modules/backports_weakref/default.nix
31:    maintainers = with maintainers; [ jpbernardy ];
```
