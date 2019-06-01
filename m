From: "davidtwco" <davidtwco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security: don't use sudo.extraRules for wheel rule
Date: Sat, 01 Jun 2019 20:14:50 +0000
Message-ID: <58396.c497974482@nixpkgs.nixlore.dev>
In-Reply-To: <58396@nixpkgs.nixlore.dev>
References: <58396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58396#issuecomment-497974482
X-GitHub-Login: davidtwco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have there been any updates on this? I just ran into the issue that this solves and it's a pretty confusing problem until you stumble upon this. For my purposes, `security.sudo.extraRules` doesn't work without this.
