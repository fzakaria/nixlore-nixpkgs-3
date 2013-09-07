From: "sergei-mironov" <sergei-mironov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Upower local libusb revert
Date: Sat, 07 Sep 2013 20:07:28 +0000
Message-ID: <942.c24008655@nixpkgs.nixlore.dev>
In-Reply-To: <942@nixpkgs.nixlore.dev>
References: <942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/942#issuecomment-24008655
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch (I hope) fixes the original shutdown problem, but it does nothing to cure upower from crashing (early exiting). Others may be using it as well, so I'd suggest to keep the topic libusb hack.
