From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Autoconf/m4 dependency error when using local nixpkgs
Date: Tue, 06 Nov 2018 07:59:39 +0000
Message-ID: <40782.c436162809@nixpkgs.nixlore.dev>
In-Reply-To: <40782@nixpkgs.nixlore.dev>
References: <40782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40782#issuecomment-436162809
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I notice that nixpkgs only depends on `autoconf-2.64` via `autoreconfHook264` which was introduced by @Ericson2314. John, any chance it would be possible to bump this build hook to use `autoconf-2.69`? Or perhaps get rid of it entirely and use the vanilla `autoreconfHook`?
