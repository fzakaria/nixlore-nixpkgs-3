From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk 2.4: fixup build by using older icu again
Date: Mon, 23 Oct 2017 10:54:20 +0000
Message-ID: <30623.c338622245@nixpkgs.nixlore.dev>
In-Reply-To: <30623@nixpkgs.nixlore.dev>
References: <30623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30623#issuecomment-338622245
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No need to mark it broken, 2.4 is already marked as insecure, which causes transitive packages to fail unless the user approves the issue: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/webkitgtk/2.4.nix#L26
