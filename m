From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dmd: 2.085.1 -> 2.091.1
Date: Wed, 22 Apr 2020 12:15:46 +0000
Message-ID: <82694.c617743093@nixpkgs.nixlore.dev>
In-Reply-To: <82694@nixpkgs.nixlore.dev>
References: <82694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82694#issuecomment-617743093
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To avoid breakage on master I reverted the merge of the ldc update https://github.com/NixOS/nixpkgs/pull/85768. Can we revert that revert here? Ref https://github.com/NixOS/nixpkgs/pull/85488#issuecomment-617425578
