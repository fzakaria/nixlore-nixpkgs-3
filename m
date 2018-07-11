From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron: add gtk2 dependency
Date: Wed, 11 Jul 2018 19:18:44 +0000
Message-ID: <43379.c404281175@nixpkgs.nixlore.dev>
In-Reply-To: <43379@nixpkgs.nixlore.dev>
References: <43379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43379#issuecomment-404281175
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we want to fix this globally, we should probably add this to https://github.com/NixOS/nixpkgs/blob/629c9011b4e1f2192b19cb06b572a9fa3775a95c/pkgs/development/tools/electron/default.nix#L50. But updating electron to support gtk3 would probably be better.
