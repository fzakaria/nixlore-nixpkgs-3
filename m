From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gVim does not recognise dead keys (for accents and diacritics)
Date: Fri, 03 Mar 2017 15:21:00 +0000
Message-ID: <23442.c283981714@nixpkgs.nixlore.dev>
In-Reply-To: <23442@nixpkgs.nixlore.dev>
References: <23442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23442#issuecomment-283981714
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your `$PATH` doesn't have `$HOME/.nix-profile/bin` before `/nix/var/nix/profiles/default/bin`?
