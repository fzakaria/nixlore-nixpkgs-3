From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factorio: 0.12.28 -> 0.12.29
Date: Sat, 09 Apr 2016 23:04:59 +0000
Message-ID: <14565.c207868392@nixpkgs.nixlore.dev>
In-Reply-To: <14565@nixpkgs.nixlore.dev>
References: <14565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14565#issuecomment-207868392
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a quick hint: You can generate the hash via `nix-hash --flat --type sha256 --base32 archive.tar` after manual downloading `https://www.factorio.com/get-download/${version}/alpha/linux64` and `https://www.factorio.com/get-download/${version}/alpha/linux32` :)
