From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nightcap: init at 0.7.0
Date: Thu, 03 Dec 2026 18:29:44 +0000
Message-ID: <595036.r6175739235@nixpkgs.nixlore.dev>
In-Reply-To: <595036@nixpkgs.nixlore.dev>
References: <595036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595036#pullrequestreview-6175739235
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261203182944.jH8PCYnsAQUnH8Wl3vmw8J2agX5BqACRlap1t-X9N58@z>

Changes requested.

builds and runs properly on `aarch64-linux` up until the sign in screen, can't confirm whether the game itself works

while building I got warnings about `sysprof-capture-4.pc` and `libunwind.pc` missing from the pkg-config search path but since it seems to be working I'm not sure if they are actually needed
