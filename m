From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tkinter: fix darwin build
Date: Sun, 18 Mar 2018 21:54:07 +0000
Message-ID: <37141.c374053425@nixpkgs.nixlore.dev>
In-Reply-To: <37141@nixpkgs.nixlore.dev>
References: <37141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37141#issuecomment-374053425
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37141&attempt_id=7d0bfccc-02ca-4508-a8b8-d5d37e553bcf)

Attempted: pythonPackages.tkinter

Partial log (click to expand)
```
these paths will be fetched (2.31 MiB download, 9.09 MiB unpacked):
  /nix/store/0f466ffbzhjpfg9hajhizk6rbl5ava9w-python2.7-tkinter-2.7.14
  /nix/store/4fdpv4a3fgnzm8wni8i8cl9hl15ysx8q-tcl-8.6.6
  /nix/store/53rz28y922vjjzipbn0iw1pyygvpfmvq-tk-8.6.6
copying path '/nix/store/4fdpv4a3fgnzm8wni8i8cl9hl15ysx8q-tcl-8.6.6' from 'https://cache.nixos.org'...
copying path '/nix/store/53rz28y922vjjzipbn0iw1pyygvpfmvq-tk-8.6.6' from 'https://cache.nixos.org'...
copying path '/nix/store/0f466ffbzhjpfg9hajhizk6rbl5ava9w-python2.7-tkinter-2.7.14' from 'https://cache.nixos.org'...
/nix/store/0f466ffbzhjpfg9hajhizk6rbl5ava9w-python2.7-tkinter-2.7.14
```
