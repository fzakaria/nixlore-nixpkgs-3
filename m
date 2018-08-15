From: "superm1" <superm1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fwupd: Cannot upgrade Lenovo T460s firmware
Date: Wed, 15 Aug 2018 19:05:29 +0000
Message-ID: <45075.c413301888@nixpkgs.nixlore.dev>
In-Reply-To: <45075@nixpkgs.nixlore.dev>
References: <45075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45075#issuecomment-413301888
X-GitHub-Login: superm1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar Yes there is some new support in fwupd 1.1.x that will handle dynamic location of the ESP, installation of the EFI binaries and safety checks.  They already are confirmed to help the arch folks that were having problems, and I suspect 1.1.1 should help NixOS too.
