From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.wireless nixos module name leads to confusion
Date: Fri, 22 Nov 2019 23:05:58 +0000
Message-ID: <73942.c557726988@nixpkgs.nixlore.dev>
In-Reply-To: <73942@nixpkgs.nixlore.dev>
References: <73942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73942#issuecomment-557726988
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I propose we rename this option set to networking.wpa_supplicant

The problem is we already have `networking.supplicant`, to complicate things further. See https://github.com/NixOS/nixpkgs/issues/22401

In my opinion we should really rewrite the whole module to be backend independent, though it's a lot of work.
