From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS doesn't support getting hostname from DHCP server
Date: Thu, 18 Jun 2020 16:45:26 +0000
Message-ID: <74847.c646160363@nixpkgs.nixlore.dev>
In-Reply-To: <74847@nixpkgs.nixlore.dev>
References: <74847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74847#issuecomment-646160363
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I think https://github.com/NixOS/nixpkgs/pull/26608 remove a similar restriction in our downstream patch, by just not creating that file via NixOS.

Looping in @lheckemann.
