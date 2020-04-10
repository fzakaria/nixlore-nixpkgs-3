From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "Revert "iso-image: normalize volumeID"", iso-image: make $ARCH shorter
Date: Fri, 10 Apr 2020 00:14:07 +0000
Message-ID: <84865.c611812532@nixpkgs.nixlore.dev>
In-Reply-To: <84865@nixpkgs.nixlore.dev>
References: <84865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84865#issuecomment-611812532
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mmilata Please see the last commit. I had to tweak the $ARCH value slightly because it was too long on aarch64-linux. They should be the same as `uname -p`.
