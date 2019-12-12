From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin: install desktop file and pixmaps
Date: Thu, 12 Dec 2019 21:59:16 +0000
Message-ID: <72418.c565205800@nixpkgs.nixlore.dev>
In-Reply-To: <72418@nixpkgs.nixlore.dev>
References: <72418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72418#issuecomment-565205800
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, you'll need to float the `version` number out into the `let` expression too and `inherit` it.  I think I'm okay with that.

`grep "let version" pkgs -R` suggests that this is not an uncommon thing to do.
