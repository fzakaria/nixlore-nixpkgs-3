From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tkinter: fix darwin build
Date: Sun, 18 Mar 2018 21:54:05 +0000
Message-ID: <37141.c374053423@nixpkgs.nixlore.dev>
In-Reply-To: <37141@nixpkgs.nixlore.dev>
References: <37141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37141#issuecomment-374053423
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37141&attempt_id=5c0d3dfe-c6ba-42e9-a5af-96e4cddb129b)

Attempted: pythonPackages.tkinter

Partial log (click to expand)
```
these paths will be fetched (0.91 MiB download, 3.06 MiB unpacked):
  /nix/store/2w2gkjycksz1gfiwf2gwc6iv26fbcq5y-tk-8.6.6
  /nix/store/vj8f2kawq5jxw7kn3ss4w79kz9092kk7-python2.7-tkinter-2.7.14
copying path '/nix/store/2w2gkjycksz1gfiwf2gwc6iv26fbcq5y-tk-8.6.6' from 'https://cache.nixos.org'...
copying path '/nix/store/vj8f2kawq5jxw7kn3ss4w79kz9092kk7-python2.7-tkinter-2.7.14' from 'https://cache.nixos.org'...
/nix/store/vj8f2kawq5jxw7kn3ss4w79kz9092kk7-python2.7-tkinter-2.7.14
```
