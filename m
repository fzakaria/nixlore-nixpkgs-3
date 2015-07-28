From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Steam: use native NixOS libraries instead of Steam Runtime
Date: Tue, 28 Jul 2015 05:02:54 +0000
Message-ID: <8299.c125448988@nixpkgs.nixlore.dev>
In-Reply-To: <8299@nixpkgs.nixlore.dev>
References: <8299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8299#issuecomment-125448988
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Steam claims that libatk-1.0.so.0 is needed for the steamwebhelper—however NixOS ships libatk.so.2 In the best case a simple sym-link might help

My `pkgs.atk` on master does contain `lib/libatk-1.0.so.0` (only).
