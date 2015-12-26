From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Several packages have sbin folders
Date: Sat, 26 Dec 2015 08:35:09 +0000
Message-ID: <11939.c167294886@nixpkgs.nixlore.dev>
In-Reply-To: <11939@nixpkgs.nixlore.dev>
References: <11939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11939#issuecomment-167294886
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What mechanism is suppressing this script in iptables, for example?

All packages on this list **do** have sbin only as symlink to bin (x86_64-linux, master). Perhaps some buildEnv confused you? (It seems you meant the same platform.)

> It looks like at least for ebtables, the sbin was intentional

The `sbin` string there was added very long ago: bb2bd151af.
