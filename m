From: "link2xt" <link2xt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: castxml cannot find stddef.h under nix-shell
Date: Sun, 11 Aug 2019 19:40:56 +0000
Message-ID: <66456.c520254616@nixpkgs.nixlore.dev>
In-Reply-To: <66456@nixpkgs.nixlore.dev>
References: <66456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66456#issuecomment-520254616
X-GitHub-Login: link2xt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this line is wrong:
https://github.com/NixOS/nixpkgs/blob/208aad46916d97b5c2a094f630edb7e470254be8/pkgs/development/tools/castxml/default.nix#L23

Looks like I need to change this one and submit a PR.
