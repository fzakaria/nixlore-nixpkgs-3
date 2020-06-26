From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/grub: support initrd secrets
Date: Fri, 26 Jun 2020 21:08:27 +0000
Message-ID: <85418.c650402313@nixpkgs.nixlore.dev>
In-Reply-To: <85418@nixpkgs.nixlore.dev>
References: <85418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85418#issuecomment-650402313
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how that could happen. The initrds for all generations should be generated each time you activate a new configuration. Could you provide more details? Did you change the path to the secret file between the generations, or just its contents?
