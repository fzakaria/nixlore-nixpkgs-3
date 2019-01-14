From: "duairc" <duairc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: quodlibet-full fails to install on nixos-unstable
Date: Mon, 14 Jan 2019 20:58:39 +0000
Message-ID: <53938.c454158967@nixpkgs.nixlore.dev>
In-Reply-To: <53938@nixpkgs.nixlore.dev>
References: <53938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53938#issuecomment-454158967
X-GitHub-Login: duairc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth if I put `doCheck = false` in the derivation, the resulting player is perfectly functional at least for my purposes. Haven't tested every feature or anything though.
