From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactor command-not-found
Date: Mon, 17 Apr 2017 15:57:00 +0000
Message-ID: <24962.c294515020@nixpkgs.nixlore.dev>
In-Reply-To: <24962@nixpkgs.nixlore.dev>
References: <24962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24962#issuecomment-294515020
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra did some work with nar listing files recently. I also had a separate proposal for fixing it inside nixpkgs, but we decided to follow the nar listing files instead. If that isn't working properly, we might consider reviving [my other proposal](https://github.com/NixOS/nixpkgs/issues/18760), which I think is easier to maintain without special support from Nix/Hydra or assumptions about binary caches.
