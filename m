From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Really obscure rust crash when compiling seemingly innocent library
Date: Mon, 17 Jul 2017 13:40:34 +0000
Message-ID: <27370.c315758557@nixpkgs.nixlore.dev>
In-Reply-To: <27370@nixpkgs.nixlore.dev>
References: <27370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27370#issuecomment-315758557
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @wizeman @Mic92 @the-kenny who seem to be fairly active Nix rust contributors

I'm guessing there's something odd we do in our build that triggers a bug, and the official rust binary release doesn't do. Perhaps `--enable-llvm-link-shared`?
