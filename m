From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Writes stall using LUKS on Atom 3xxx Processor
Date: Wed, 28 Nov 2018 21:50:18 +0000
Message-ID: <40282.c442618052@nixpkgs.nixlore.dev>
In-Reply-To: <40282@nixpkgs.nixlore.dev>
References: <40282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40282#issuecomment-442618052
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to
https://01.org/sites/default/files/downloads/intelr-quickassist-technology/336211-008qatrelnotes.pdf section 3.1.2:
![2018-11-28-224847_850x422_scrot](https://user-images.githubusercontent.com/638836/49184516-e4bf8700-f35f-11e8-9fe6-49dbe7ebe5fc.png)

So using this module for any kind of dm-crypt related work is probably a bad idea. We should blacklist / remove it per default…
