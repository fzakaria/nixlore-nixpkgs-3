From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add dunst service
Date: Mon, 25 Mar 2019 20:45:57 +0000
Message-ID: <58209.c476370277@nixpkgs.nixlore.dev>
In-Reply-To: <58209@nixpkgs.nixlore.dev>
References: <58209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58209#issuecomment-476370277
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other changes:
* Use writeText instead of toFile to allow e.g. rules to reference storepaths properly.
* Don't add the wrapper to systemPackages by default

~~I still have some problem with running scripts from the systemd services context though.~~ that was just me being stupid..
