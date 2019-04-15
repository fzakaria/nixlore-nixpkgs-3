From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsUnstable: 0.8.0-rc3 -> 2019-04-01
Date: Mon, 15 Apr 2019 20:40:09 +0000
Message-ID: <58795.c483409806@nixpkgs.nixlore.dev>
In-Reply-To: <58795@nixpkgs.nixlore.dev>
References: <58795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58795#issuecomment-483409806
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This said, I don't use zfsUnstable, and people probably generally shouldn't use it unless they have excellent backup hygiene based on more than just `zfs send` and don't mind restoring. I think this update is scary, but I also don't feel it is up to (or impacts) me. However, I also feel that if you've been using ZFS for long enough for TRIM to matter, you can probably wait until 0.8.0-rc4 comes out.
