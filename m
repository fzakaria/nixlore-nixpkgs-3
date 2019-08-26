From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gettext doesn't build on unstable.
Date: Mon, 26 Aug 2019 03:22:41 +0000
Message-ID: <67474.c524700870@nixpkgs.nixlore.dev>
In-Reply-To: <67474@nixpkgs.nixlore.dev>
References: <67474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67474#issuecomment-524700870
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nevermind, I had added `doCheckByDefault` in my .config/nixpkgs/config.nix and it was the culprit.
