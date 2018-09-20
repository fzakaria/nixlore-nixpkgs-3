From: "superm1" <superm1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fwupd: Cannot upgrade Lenovo T460s firmware
Date: Thu, 20 Sep 2018 17:38:12 +0000
Message-ID: <45075.c423270469@nixpkgs.nixlore.dev>
In-Reply-To: <45075@nixpkgs.nixlore.dev>
References: <45075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45075#issuecomment-423270469
X-GitHub-Login: superm1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds like https://github.com/hughsie/fwupd/issues/709

From my opinion of reading the circumstances around it it sounds like a Lenovo bug to me, but you can share the `efibootmgr` output that was cached before the update to that bug to add some statistics to it that maybe will lead the lenovo guys to conclude what's wrong (don't know if they actually look at this stuff tough).
