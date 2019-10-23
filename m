From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: support sudo + --target-host
Date: Wed, 23 Oct 2019 06:06:55 +0000
Message-ID: <71143.c545283199@nixpkgs.nixlore.dev>
In-Reply-To: <71143@nixpkgs.nixlore.dev>
References: <71143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71143#issuecomment-545283199
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just find the assumption a bit weird, why would I want to use sudo remotely because it was used locally and the other way around?
Somebody might use `sudo` locally because the configuration is not owned by the current user. Somebody might not want to type in a sudo password locally while it might be needed when deploying remotely.
