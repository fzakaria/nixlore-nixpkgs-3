From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: patchelf fails in chromium 56 build with widevine plugin
Date: Mon, 22 Jan 2018 01:50:37 +0000
Message-ID: <22333.c359303790@nixpkgs.nixlore.dev>
In-Reply-To: <22333@nixpkgs.nixlore.dev>
References: <22333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22333#issuecomment-359303790
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue has been fixed, `patchelf` no longer fails.
Unfortunately, now `chromium` with `enableWideVine` segfaults on start. Please discuss further in  https://github.com/NixOS/nixpkgs/issues/34123
