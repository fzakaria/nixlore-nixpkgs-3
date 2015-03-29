From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: increase the size of efi-image where needed
Date: Sun, 29 Mar 2015 20:11:01 +0000
Message-ID: <6796.c87467575@nixpkgs.nixlore.dev>
In-Reply-To: <6796@nixpkgs.nixlore.dev>
References: <6796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6796#issuecomment-87467575
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit e19ac248ae59 should be cherry-pickable (probably with a simple conflict). I suppose it's safe, if someone tests a system booting from it (VM-only tests might be good enough).
