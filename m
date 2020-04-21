From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert grub update, grub 2.04 -> 2.02
Date: Tue, 21 Apr 2020 22:40:20 +0000
Message-ID: <85704.c617449934@nixpkgs.nixlore.dev>
In-Reply-To: <85704@nixpkgs.nixlore.dev>
References: <85704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85704#issuecomment-617449934
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So reverting will probably break someone's setup, and not reverting may have someone jump into https://github.com/NixOS/nixpkgs/issues/61718. I'm not sure there's a happy medium here.
