From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: use mailcap mime.types
Date: Wed, 28 Aug 2019 08:49:52 +0000
Message-ID: <67566.c525647743@nixpkgs.nixlore.dev>
In-Reply-To: <67566@nixpkgs.nixlore.dev>
References: <67566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67566#issuecomment-525647743
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, most other distributions don't ship the nginx mime.types and instead use mime.types from the mailcap package and depend on it:
https://git.archlinux.org/svntogit/packages.git/tree/trunk/PKGBUILD?h=packages/nginx#n114
https://src.fedoraproject.org/rpms/nginx/blob/HEAD/f/nginx.spec?h=master#_300
