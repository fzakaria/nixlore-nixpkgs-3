From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] build GTK icon caches for some packages
Date: Mon, 08 Oct 2018 19:30:42 +0000
Message-ID: <47690.c427952583@nixpkgs.nixlore.dev>
In-Reply-To: <47690@nixpkgs.nixlore.dev>
References: <47690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47690#issuecomment-427952583
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently for most icon theme packages the icon cache is created when the package is built. The exception is the `hicolor` icon theme, whose cache is built by `nixpkgs/nixos/modules/config/system-path.nix`. Some icon themes though  are missing a cache. The goal of this PR is to provide the cache for some of them.

As far as I know no other infra-structure is currently provided to build icon caches.
