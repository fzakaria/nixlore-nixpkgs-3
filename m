From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openshot-qt: 2.1.0 -> 2.2.0
Date: Mon, 13 Feb 2017 10:31:14 +0000
Message-ID: <22710.c279349002@nixpkgs.nixlore.dev>
In-Reply-To: <22710@nixpkgs.nixlore.dev>
References: <22710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22710#issuecomment-279349002
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, my mistakes.
Yes, there are some cosmetic changes, that doesn't change the output at all, but make the code more uniform and easier to read. I don't know about documented strict guidelines of style for Nixpkgs expressions, but I invariably follow some templates: spaces before/after braces, merge lines, rearrange parameters etc.

And yes, I have forgotten to save some pieces of work, like changing all qt55 pieces. But I have tested with qt57 and openshot runs fine. I will fix this now.
