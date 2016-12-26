From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Xournal: Darwin support
Date: Mon, 26 Dec 2016 12:01:03 +0000
Message-ID: <21400.c269204959@nixpkgs.nixlore.dev>
In-Reply-To: <21400@nixpkgs.nixlore.dev>
References: <21400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21400#issuecomment-269204959
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is using `lib` in the attributes at the head discouraged? I was not too sure about it, think I saw different styles in different files.

Not really, but AFAIK `stdenv.lib` is used a lot more for package definitions, probably because a most packages already need stdenv for mkDerivation, ...
