From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Activation script snippet "nix" failed
Date: Fri, 03 Jan 2020 20:33:59 +0000
Message-ID: <72372.c570690372@nixpkgs.nixlore.dev>
In-Reply-To: <72372@nixpkgs.nixlore.dev>
References: <72372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72372#issuecomment-570690372
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it happens during large upgrades during which nix is upgraded. It would make sense to not restart nix mid-script but rather do it at the end, if that's what's causing it.
