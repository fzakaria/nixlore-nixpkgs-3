From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add libirecovery and idevicerestore
Date: Tue, 13 Aug 2019 00:13:50 +0000
Message-ID: <59427.c520640810@nixpkgs.nixlore.dev>
In-Reply-To: <59427@nixpkgs.nixlore.dev>
References: <59427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59427#issuecomment-520640810
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @nh2 I'm noticing that libirecovery propagates `libusb` but `libusb` is `Requires.private` and I don't see `readline` in the .pc

Good point, I've changed to make them `buildInputs` instead.
