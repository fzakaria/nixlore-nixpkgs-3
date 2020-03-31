From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iso-image: normalize volumeID
Date: Tue, 31 Mar 2020 00:07:03 +0000
Message-ID: <83551.c606317116@nixpkgs.nixlore.dev>
In-Reply-To: <83551@nixpkgs.nixlore.dev>
References: <83551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83551#issuecomment-606317116
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No it does not: https://wiki.osdev.org/ISO_9660#String_format

Maybe implementations follow [Postel’s law](https://en.wikipedia.org/wiki/Robustness_principle) but if the wiki is correct, we can only use `[A-Z0-9_]{1,32}`.
