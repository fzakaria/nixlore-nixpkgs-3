From: "nikp123" <nikp123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gparted unable to use exfat filesystem
Date: Thu, 02 May 2024 13:34:19 +0000
Message-ID: <77599.c2090517273@nixpkgs.nixlore.dev>
In-Reply-To: <77599@nixpkgs.nixlore.dev>
References: <77599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77599#issuecomment-2090517273
X-GitHub-Login: nikp123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is now. All we need to do to fix this is to ``exfatprogs`` via nix-shell to the $PATH for it to be recognized and to be used.
See support chart: https://gparted.org/

Does this require for the issue to be reopened or something else?
