From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.withPackages example doesn't work in shell.nix
Date: Thu, 07 Dec 2017 16:30:12 +0000
Message-ID: <32372.c350020765@nixpkgs.nixlore.dev>
In-Reply-To: <32372@nixpkgs.nixlore.dev>
References: <32372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32372#issuecomment-350020765
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last line should be
```
(python35.withPackages (ps: [ps.numpy ps.toolz])).env
```
