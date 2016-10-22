From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bareos: add service module for bareos
Date: Sat, 22 Oct 2016 17:31:11 +0000
Message-ID: <19607.c255542057@nixpkgs.nixlore.dev>
In-Reply-To: <19607@nixpkgs.nixlore.dev>
References: <19607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19607#issuecomment-255542057
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module should be listed in `nixos/modules/module-list.nix`.
Also I got an evaluation error, when trying to enable it ( `listen` is defined after usage).
