From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/iftop: fix non-deterministic failure
Date: Thu, 31 May 2018 10:59:21 +0000
Message-ID: <41309.c393494348@nixpkgs.nixlore.dev>
In-Reply-To: <41309@nixpkgs.nixlore.dev>
References: <41309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41309#issuecomment-393494348
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the reason behind this module is that you don't need to run iftop as root anymore thanks to the setcap wrapper: https://github.com/NixOS/nixpkgs/blob/ba391b82485d8cfbad7433b4a45a2060955eb952/nixos/modules/programs/iftop.nix#L14-L15
