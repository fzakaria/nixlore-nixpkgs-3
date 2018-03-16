From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tkinter: fix darwin build
Date: Fri, 16 Mar 2018 20:33:00 +0000
Message-ID: <37141.c373836867@nixpkgs.nixlore.dev>
In-Reply-To: <37141@nixpkgs.nixlore.dev>
References: <37141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37141#issuecomment-373836867
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37141&attempt_id=1b1e15af-832f-435a-a1f2-a17d8299dbba)

Attempted: pythonPackages.tkinter

Partial log (click to expand)
```
these paths will be fetched (0.84 MiB download, 2.94 MiB unpacked):
  /nix/store/0f466ffbzhjpfg9hajhizk6rbl5ava9w-python2.7-tkinter-2.7.14
  /nix/store/53rz28y922vjjzipbn0iw1pyygvpfmvq-tk-8.6.6
copying path '/nix/store/53rz28y922vjjzipbn0iw1pyygvpfmvq-tk-8.6.6' from 'https://cache.nixos.org'...
copying path '/nix/store/0f466ffbzhjpfg9hajhizk6rbl5ava9w-python2.7-tkinter-2.7.14' from 'https://cache.nixos.org'...
/nix/store/0f466ffbzhjpfg9hajhizk6rbl5ava9w-python2.7-tkinter-2.7.14
```
