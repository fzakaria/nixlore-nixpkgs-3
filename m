From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: add versioning
Date: Thu, 14 Nov 2019 15:56:22 +0000
Message-ID: <73405.c553951394@nixpkgs.nixlore.dev>
In-Reply-To: <73405@nixpkgs.nixlore.dev>
References: <73405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73405#issuecomment-553951394
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note you can test whether the issue still occurs with
```
$ nix-build -A metrics pkgs/top-level/release.nix 
```
