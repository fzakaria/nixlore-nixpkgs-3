From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goffice: 0.10.43 -> 0.10.44
Date: Sun, 16 Dec 2018 20:42:09 +0000
Message-ID: <52305.c447674154@nixpkgs.nixlore.dev>
In-Reply-To: <52305@nixpkgs.nixlore.dev>
References: <52305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52305#issuecomment-447674154
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ran locally `nix-review pr 52305`. The only failing package is `nip2` which seems to be broken on master as well: https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.nip2.x86_64-linux
