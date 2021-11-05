From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: should `nixos-rebuild switch` warn instead of silently failing to replace regular files with a symlink?
Date: Fri, 05 Nov 2021 13:58:10 +0000
Message-ID: <22063.c961916064@nixpkgs.nixlore.dev>
In-Reply-To: <22063@nixpkgs.nixlore.dev>
References: <22063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22063#issuecomment-961916064
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just came across this or a similar issue: not directly after `nixos-rebuild switch`, but the CUPS service does not link files existing in `/etc/cups`, and my configuration silently failed.
