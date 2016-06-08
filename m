From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start gdm with gnome 3.20
Date: Wed, 08 Jun 2016 11:45:02 +0000
Message-ID: <16063.c224565450@nixpkgs.nixlore.dev>
In-Reply-To: <16063@nixpkgs.nixlore.dev>
References: <16063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16063#issuecomment-224565450
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `autologin` is indeed the reason why your test passes and it doesn't work on my computer. If I turn on gdm's autologin, I can then successfully access gnome 3.20.
