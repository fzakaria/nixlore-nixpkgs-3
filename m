From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron: 1.8.1 -> 1.7.9
Date: Sun, 17 Dec 2017 20:12:50 +0000
Message-ID: <32768.c352281926@nixpkgs.nixlore.dev>
In-Reply-To: <32768@nixpkgs.nixlore.dev>
References: <32768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32768#issuecomment-352281926
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`electron` is currently used only in 2 derivations (`rambox`, `nix-tour`). Maintaining one Electron branch is troublesome enough, given it's a binary derivation with 4-5 target platforms. And their beta branch apparently can contain critical bugs.

Those facts combined make me think that it's more trouble than it's worth.
