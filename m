From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud: make upgrades more robust
Date: Sun, 11 Nov 2018 22:59:41 +0000
Message-ID: <50251.c437713495@nixpkgs.nixlore.dev>
In-Reply-To: <50251@nixpkgs.nixlore.dev>
References: <50251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50251#issuecomment-437713495
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could probably fix this by adding dependencies to the mysql / postgresql database if dbhost is localhost, or add some more `RestartSec` to the nextcloud units, I wanted to collect opinions first :-)
