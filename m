From: "dadada" <dadada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.03] nixos-rebuild fails to switch system configuration
Date: Mon, 27 Apr 2020 09:24:24 +0000
Message-ID: <86047.c619852822@nixpkgs.nixlore.dev>
In-Reply-To: <86047@nixpkgs.nixlore.dev>
References: <86047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86047#issuecomment-619852822
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `if [ -n "$SUDO_USER" ]; then` bit.

My guess would be that `$SUDO_USER` is not passed to the new version of nixos-rebuild or the env is lost somehow.
