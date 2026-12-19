From: "giorgiga" <giorgiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snapper: use systemd units from upstream
Date: Sat, 19 Dec 2026 21:19:08 +0000
Message-ID: <604300.c7874888598@nixpkgs.nixlore.dev>
In-Reply-To: <604300@nixpkgs.nixlore.dev>
References: <604300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604300#issuecomment-7874888598
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@booxter I don't plan to :)

I closed this because there's nothing salvageable here if the approach is incorrect.

Personally, I'll refactor this code into a custom module and continue using it. I'd rather lose the ability to use mkForce (especially since I don't use it 😜) if it means I can have the "official" unit definitions that upstream keeps up-to-date.
