From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitlab: 12.8.10 -> 12.10.6
Date: Mon, 20 Apr 2020 15:22:46 +0000
Message-ID: <85293.c616624107@nixpkgs.nixlore.dev>
In-Reply-To: <85293@nixpkgs.nixlore.dev>
References: <85293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85293#issuecomment-616624107
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, this comment actually fell off my radar.

The `./update.py update-data` script has a `--rev` argument, unfortunately didn't have for `update-all`, meaning you'd have had to run the individual stages manually without any good reason.

I fixed this and ran the update, PR in https://github.com/NixOS/nixpkgs/pull/85623.
