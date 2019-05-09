From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adds pkgsCross.gnu32 and pkgsCross.gnu64 platforms
Date: Thu, 09 May 2019 23:17:23 +0000
Message-ID: <61038.c491100361@nixpkgs.nixlore.dev>
In-Reply-To: <61038@nixpkgs.nixlore.dev>
References: <61038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61038#issuecomment-491100361
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For successful cross compiling, one of the firsthings that needs to be fixed is binutils, which currently does't compile on Darwin, so this MR alone does not help yet.

This already helps for other use cases like cross compiling x86_64 from arm. Big thumbs up from me.
