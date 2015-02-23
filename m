From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] Fix naming conflict between Node and io.js packages
Date: Mon, 23 Feb 2015 12:39:11 +0000
Message-ID: <6531.c75534365@nixpkgs.nixlore.dev>
In-Reply-To: <6531@nixpkgs.nixlore.dev>
References: <6531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6531#issuecomment-75534365
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed in https://github.com/NixOS/nixpkgs/commit/60993d7716c51a246935545f7a3e2ce7952e133e also i have added platform support and support for optionalDependenceies and a lot of more other fixes https://github.com/NixOS/nixpkgs/commit/b2fdcf801ce08bf0c44e63bafe8ae2c720704da7 most of packages now build with nodejs, except some deprecated ones that do not support nodejs 0.12 (i haven't tested iojs).
