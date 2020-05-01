From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayfire: init at 0.3.1
Date: Fri, 01 May 2020 17:47:56 +0000
Message-ID: <76759.c622490130@nixpkgs.nixlore.dev>
In-Reply-To: <76759@nixpkgs.nixlore.dev>
References: <76759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76759#issuecomment-622490130
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the ticket here? [Current release of wayfire should be compatible](https://github.com/WayfireWM/wayfire/blob/0.4.0/meson.build#L32) with the [current version of wlroots in nixpkgs](https://github.com/NixOS/nixpkgs/blob/1be9d1e8b038bbe14bd7fe276108eb902263ca66/pkgs/development/libraries/wlroots/default.nix#L9).

Edit: I started picking up the work from @Thra11 . Feel free to pull from https://github.com/wucke13/nixpkgs/tree/wayfire, I hope to add expressions for the other, new wayfire components in the following days. I'd love to see this in-tree soon
