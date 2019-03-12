From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: 1.0.1 -> 1.1.0
Date: Tue, 12 Mar 2019 10:36:17 +0000
Message-ID: <57364.c471946320@nixpkgs.nixlore.dev>
In-Reply-To: <57364@nixpkgs.nixlore.dev>
References: <57364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57364#issuecomment-471946320
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed. it happened because vgo2nix called nix-prefetch-git without the `--fetch-submodules` flag https://github.com/adisbladis/vgo2nix/commit/c3cf0554e9c6b721097276c09d0b416b50ae5650
