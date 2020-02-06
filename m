From: "agateblue" <agateblue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to bind mount on certain hard drives
Date: Thu, 06 Feb 2020 13:21:33 +0000
Message-ID: <67465.c582902771@nixpkgs.nixlore.dev>
In-Reply-To: <67465@nixpkgs.nixlore.dev>
References: <67465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67465#issuecomment-582902771
X-GitHub-Login: agateblue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried to do the install on a non-encrypted partition, with the same result (so at least we know it's not related to LUKS/disk encryption).

Edit: Stumbled upon https://discourse.nixos.org/t/nixos-install-unable-to-bind-mount/3786/6 and since the OP is using a SSD, just like myself, it may be hardware-related? My disk is a Samsung SSD 850 EVO 250GB.
