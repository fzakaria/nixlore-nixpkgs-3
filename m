From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc-wrapper breaks building precompiled headers
Date: Thu, 14 Apr 2016 13:42:18 +0000
Message-ID: <1835.c209948152@nixpkgs.nixlore.dev>
In-Reply-To: <1835@nixpkgs.nixlore.dev>
References: <1835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1835#issuecomment-209948152
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

However, the `-x language` workaround now works. This patch to `wxWidgets` allows it to be built with precompiled headers on 16.03.

[0001-Enable-use-of-precompiled-headers-in-Nix.patch.txt](https://github.com/NixOS/nixpkgs/files/219219/0001-Enable-use-of-precompiled-headers-in-Nix.patch.txt)
