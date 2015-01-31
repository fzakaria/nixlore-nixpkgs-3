From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] nixos: iso-image: use syslinux bootloader for USB booting support
Date: Sat, 31 Jan 2015 19:31:33 +0000
Message-ID: <4678.c72332341@nixpkgs.nixlore.dev>
In-Reply-To: <4678@nixpkgs.nixlore.dev>
References: <4678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4678#issuecomment-72332341
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for giving it a go. I think it's best to determine what exactly goes wrong. I've put up a speadsheet with the combinations of the different related variables, which should give us some idea what to test. I've filled in @lethalman and @falsifian, please confirm this is indeed correct. If anyone is doing more tests, please fill them into the speadsheet.

https://docs.google.com/spreadsheets/d/103doEIjC_Sk_nkmSq9stkVD3tbh4st_4JKYLlXAel84/edit?usp=sharing

For me the memtest did boot, but once I started the actual testing, it would reboot. Not sure why yet.
