From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dwarf-fortress: tileset regression
Date: Tue, 06 Nov 2018 23:09:35 +0000
Message-ID: <49819.c436442965@nixpkgs.nixlore.dev>
In-Reply-To: <49819@nixpkgs.nixlore.dev>
References: <49819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49819#issuecomment-436442965
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I understand it know, but I'm not sure how this ever worked:
if theme is a attribute it's content is added to ~/.local/share/df_linux if it's a string is gets the attribute with it's name from themes and adds those contents to ~.local/... 
But it never actually copies the data/art directory where the fonts reside.
And it never changes the FONT value in data/init/init.txt.
