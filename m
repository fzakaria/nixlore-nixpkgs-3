From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: Steam openssl fix
Date: Mon, 03 Apr 2017 02:27:54 +0000
Message-ID: <23034.c291035991@nixpkgs.nixlore.dev>
In-Reply-To: <23034@nixpkgs.nixlore.dev>
References: <23034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23034#issuecomment-291035991
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been testing #23034 cherry-picked onto nixos-17.03 and it seems to fix the issue.  I haven't yet found any new breakage.  I'm using an nVidia card with the proprietary drivers.

Tested and confirmed working so far:

- Life Is Strange
- Cook, Serve, Delicious
- The Talos Principle
- Fez
- Hyper Light Drifter
- Snakebird
- Stardew Valley
- Stellaris
- Portal
- Portal 2
