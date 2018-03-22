From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: 2.2.3 -> 2.2.4
Date: Thu, 22 Mar 2018 16:07:26 +0000
Message-ID: <37630.c375362334@nixpkgs.nixlore.dev>
In-Reply-To: <37630@nixpkgs.nixlore.dev>
References: <37630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37630#issuecomment-375362334
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37630&attempt_id=719e2b44-cfa8-4cf6-9aa1-70c8dd86976e)

Attempted: gdal

Partial log (click to expand)
```
    return nullptr;
           ^
1 error generated.
[3/158] Building CXX object CMakeFiles/poppler.dir/goo/GooList.cc.o
[4/158] Building CXX object CMakeFiles/poppler.dir/goo/GooTimer.cc.o
[5/158] Building CXX object CMakeFiles/poppler.dir/goo/gfile.cc.o
ninja: build stopped: subcommand failed.
builder for '/nix/store/1hdp52grh3rz4cf8b2bip4hc0q6ckahh-poppler-glib-0.62.0.drv' failed with exit code 1
cannot build derivation '/nix/store/wq6rvxc54yi228ifpfg5xash020sshvy-gdal-2.2.4.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/wq6rvxc54yi228ifpfg5xash020sshvy-gdal-2.2.4.drv' failed
```
