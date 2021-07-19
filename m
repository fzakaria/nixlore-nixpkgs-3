From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox-bin should support darwin
Date: Mon, 19 Jul 2021 08:33:09 +0000
Message-ID: <71689.c882357092@nixpkgs.nixlore.dev>
In-Reply-To: <71689@nixpkgs.nixlore.dev>
References: <71689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71689#issuecomment-882357092
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@atemu, you can provide a `--name 'firefox-app-latest.dmg'` to `nix-prefetch-url`, that should allow you to workaround the space problem if you want to continue your work. Of course you need to provide the same name to the `fetchurl` call.

Fwiw, the expression I shared in #53979 is very similar to cmacrae's so you could use that as well.
