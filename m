From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: alacritty: broken darwin build
Date: Sat, 03 Nov 2018 20:12:12 +0000
Message-ID: <49693.c435617384@nixpkgs.nixlore.dev>
In-Reply-To: <49693@nixpkgs.nixlore.dev>
References: <49693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49693#issuecomment-435617384
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mhm. I hope this is not due linking llvm against the system version: https://hydra.nixos.org/build/83279533/nixlog/1 No, we are still using a bundled version as the pr is still open: https://github.com/NixOS/nixpkgs/pull/49557
