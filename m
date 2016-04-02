From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnome3.20: init at 3.20.0
Date: Sat, 02 Apr 2016 05:53:50 +0000
Message-ID: <14366.c204652191@nixpkgs.nixlore.dev>
In-Reply-To: <14366@nixpkgs.nixlore.dev>
References: <14366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14366#issuecomment-204652191
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strange. It should work if they passed "correct" cflags.

```
$ nix-shell -I nixpkgs=. -p pkgconfig -p harfbuzz
$ pkg-config --cflags harfbuzz
-I/nix/store/bvx3xyrcpfdf8rl00kg75cwkcwcardaq-harfbuzz-1.1.2/include/harfbuzz
```
