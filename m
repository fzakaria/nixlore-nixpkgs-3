From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: upgrade from 3.1.0 to 3.2.0
Date: Tue, 24 Jan 2017 11:33:04 +0000
Message-ID: <22084.c274779944@nixpkgs.nixlore.dev>
In-Reply-To: <22084@nixpkgs.nixlore.dev>
References: <22084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22084#issuecomment-274779944
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah I didn't know about #21552. Thanks for pointing it out to me.

Regarding the downloads during the build phase, I also noticed that myself. What I can do is download these files via `fetchurl` to the nix store like we do for `ippicv`.
