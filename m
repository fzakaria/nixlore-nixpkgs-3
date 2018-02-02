From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] translate-toolkit: Init at 2.2.5
Date: Fri, 02 Feb 2018 15:31:42 +0000
Message-ID: <30307.c362618409@nixpkgs.nixlore.dev>
In-Reply-To: <30307@nixpkgs.nixlore.dev>
References: <30307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30307#issuecomment-362618409
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you actually move the package to `pkgs/development/python-modules/translate-toolkit` and then use `callPackage` inside `python-packages.nix`?
