From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/grub: support initrd secrets
Date: Sat, 18 Apr 2020 22:18:44 +0000
Message-ID: <85418.c615962262@nixpkgs.nixlore.dev>
In-Reply-To: <85418@nixpkgs.nixlore.dev>
References: <85418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85418#issuecomment-615962262
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I see now. The current code assumes that all generations either do or don't have initrd secrets enabled, which obviously isn't the case when you first enable the option.
