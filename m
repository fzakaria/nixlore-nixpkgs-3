From: "TomSmeets" <TomSmeets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib.evalModules: module order is reversed
Date: Thu, 28 Feb 2019 15:16:09 +0000
Message-ID: <56519.c468310655@nixpkgs.nixlore.dev>
In-Reply-To: <56519@nixpkgs.nixlore.dev>
References: <56519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56519#issuecomment-468310655
X-GitHub-Login: TomSmeets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed that this has been here since the introduction of `evalModules` in 0e333688cea468a28516bf6935648c03ed62a7bb:
https://github.com/NixOS/nixpkgs/blob/0e333688cea468a28516bf6935648c03ed62a7bb/lib/modules.nix#L13-L16
