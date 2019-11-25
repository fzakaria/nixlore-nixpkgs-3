From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-options-doc: fix string context issues
Date: Mon, 25 Nov 2019 11:47:37 +0000
Message-ID: <73966.c558120561@nixpkgs.nixlore.dev>
In-Reply-To: <73966@nixpkgs.nixlore.dev>
References: <73966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73966#issuecomment-558120561
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

iirc this will fail regardless, there should be no /nix/store paths in the manual (there's a check for that).
