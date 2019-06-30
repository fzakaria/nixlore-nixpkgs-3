From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11: 418.74 -> 430.26
Date: Sun, 30 Jun 2019 15:00:21 +0000
Message-ID: <63860.c507043212@nixpkgs.nixlore.dev>
In-Reply-To: <63860@nixpkgs.nixlore.dev>
References: <63860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63860#issuecomment-507043212
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to build it, but it fails building (most probably unrelated)  `qtbase`
```
nixos-rebuild boot -I nixpkgs=https://github.com/eadwu/nixpkgs/archive/nvidia_x11/430.26.tar.gz
```
