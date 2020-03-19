From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libusb-compat: fix up the .so so it can find libusb1
Date: Thu, 19 Mar 2020 17:00:31 +0000
Message-ID: <82944.c601299233@nixpkgs.nixlore.dev>
In-Reply-To: <82944@nixpkgs.nixlore.dev>
References: <82944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82944#issuecomment-601299233
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for pointing this out. Weird that it now requires setting the `RPATH` manually, I could've sworn to have tested libusb-compat with the old PR. However that was 2018, my brain may just confuse some things.
