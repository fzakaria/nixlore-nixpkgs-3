From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scyther: init at 1.1.3
Date: Sat, 01 Jul 2017 14:36:04 +0000
Message-ID: <27006.c312435501@nixpkgs.nixlore.dev>
In-Reply-To: <27006@nixpkgs.nixlore.dev>
References: <27006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27006#issuecomment-312435501
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh I just figured it out, I was able to remove the `__inline__` patch, I fixed it by adding the -std=gnu89 flag explicitly, because it was only recently added (not present in versions other than master).
