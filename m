From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Our `element-desktop` is not built with encrypted chat search support
Date: Mon, 23 Nov 2020 16:41:07 +0000
Message-ID: <87752.c732280034@nixpkgs.nixlore.dev>
In-Reply-To: <87752@nixpkgs.nixlore.dev>
References: <87752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87752#issuecomment-732280034
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, element seems to use its own build system `hak` to build these native dependencies. It tries to download and build those itself with cargo and stuff. Seems quite complicated to package.
