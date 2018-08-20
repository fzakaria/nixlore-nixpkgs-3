From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] xorg: allow overriding via overrideScope'
Date: Mon, 20 Aug 2018 16:21:40 +0000
Message-ID: <45328.c414376677@nixpkgs.nixlore.dev>
In-Reply-To: <45328@nixpkgs.nixlore.dev>
References: <45328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45328#issuecomment-414376677
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is at the point that I need some feedback. Some questions:

 - why did the old version import some dependencies for xorg via `inherit (buildPlatform) ...;`? Does this break cross?
 - the "has clean-up" tag suggests a removed package, but there shouldn't be any. How do I list changes?
