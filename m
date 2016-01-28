From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Closure size WIP
Date: Thu, 28 Jan 2016 12:58:59 +0000
Message-ID: <11597.c176171116@nixpkgs.nixlore.dev>
In-Reply-To: <11597@nixpkgs.nixlore.dev>
References: <11597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11597#issuecomment-176171116
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `stdman` problem was that developer documentation (such as `man3`) is now stripped from packages by default or moved into `.docdev` if defined. I passed nixpkgs/pkgs/data/documentation files in c979012.
