From: "ookhoi" <ookhoi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iwlwifi regression: wifi dies after some uptime
Date: Mon, 27 Feb 2017 08:34:21 +0000
Message-ID: <22365.c282658013@nixpkgs.nixlore.dev>
In-Reply-To: <22365@nixpkgs.nixlore.dev>
References: <22365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22365#issuecomment-282658013
X-GitHub-Login: ookhoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've removed all iwlwifi-8000C-2[2-7].ucode firmware files to make iwlwifi-8000C-21.ucode the first option. On my P70 with Intel 8260 chipset wifi works again.

https://bugzilla.redhat.com/show_bug.cgi?id=1390453 suggests version 22 is broken.
