From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: use multiple outputs for GNUInstallDirs
Date: Wed, 26 Dec 2018 00:18:06 +0000
Message-ID: <52859.c449880909@nixpkgs.nixlore.dev>
In-Reply-To: <52859@nixpkgs.nixlore.dev>
References: <52859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52859#issuecomment-449880909
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, perhaps `libexec` should be left with `lib`.

> It can serve as a reminder to pester upstream about it.

These warnings can hardly serve that purpose: before this discussion I had no idea that `CMAKE_INSTALL_LIBDIR` might indicate an omission upstream rather than, say, the fact that a package does not install libraries.
