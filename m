From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incredibly ugly font rendering in NixOS when anti-aliasing is disabled
Date: Wed, 04 Oct 2017 15:31:20 +0000
Message-ID: <30085.c334195094@nixpkgs.nixlore.dev>
In-Reply-To: <30085@nixpkgs.nixlore.dev>
References: <30085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30085#issuecomment-334195094
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the current FreeType version in NixPkgs I set `fonts.fontconfig.hinting.autohint = true;` — but I use DejaVu fonts, not Liberation. Maybe Debian has less in the global config so your local config works in a simpler initial environment.
