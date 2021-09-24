From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos module for dunst
Date: Fri, 24 Sep 2021 12:38:03 +0000
Message-ID: <47398.c926591916@nixpkgs.nixlore.dev>
In-Reply-To: <47398@nixpkgs.nixlore.dev>
References: <47398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47398#issuecomment-926591916
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The most up-to-date work is https://github.com/NixOS/nixpkgs/pull/112100.
The module basically works, but there are two issues:
1. dbus autospawning (an incorrectly configured) dunst if not running
2. configuration not being reload after a rebuild
