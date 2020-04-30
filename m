From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Weird graphical glitches
Date: Thu, 30 Apr 2020 10:56:25 +0000
Message-ID: <86212.c621761258@nixpkgs.nixlore.dev>
In-Reply-To: <86212@nixpkgs.nixlore.dev>
References: <86212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86212#issuecomment-621761258
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems JTojnar got the hash wrong; I don't know why.  I'm getting the same one as you.
```
$ nix-prefetch-url --unpack https://github.com/NixOS/nixpkgs/archive/9073a0cb8b2f419785a60969e11e96733f29b200.tar.gz
unpacking...
[18.1 MiB DL]
path is '/nix/store/l7b04q2x3dlgjnz57dgqjr6yg3vb6hvd-9073a0cb8b2f419785a60969e11e96733f29b200.tar.gz'
18yshdnzjh2azaff5k5rmvc44w2x59abk5wc9gwmrypg708qdn2w
```
Hashes can be written in multiple formats, but that's not an issue in here.
