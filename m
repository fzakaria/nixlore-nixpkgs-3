From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avidemux: 2.5.6 -> 2.6.12
Date: Tue, 29 Mar 2016 09:23:16 +0000
Message-ID: <14218.c202797353@nixpkgs.nixlore.dev>
In-Reply-To: <14218@nixpkgs.nixlore.dev>
References: <14218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14218#issuecomment-202797353
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- The package is no longer built by hydra. I think it would be due to depending on unfree stuff (probably faac/faad, maybe others).
- BTW: on 16.03 where we don't have this PR, i686-linux version fails to build. http://hydra.nixos.org/build/33742973/nixlog/1/raw
