From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fstab "user" and "users" options need setuid mount/umount commands
Date: Mon, 14 Sep 2015 10:51:16 +0000
Message-ID: <9848.c140036522@nixpkgs.nixlore.dev>
In-Reply-To: <9848@nixpkgs.nixlore.dev>
References: <9848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9848#issuecomment-140036522
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we should make mount setuid. The modern approach is to use udisks.
