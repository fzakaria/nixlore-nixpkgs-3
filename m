From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] nixos: iso-image: use syslinux bootloader for USB booting support
Date: Tue, 04 Nov 2014 12:22:07 +0000
Message-ID: <4678.c61631825@nixpkgs.nixlore.dev>
In-Reply-To: <4678@nixpkgs.nixlore.dev>
References: <4678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4678#issuecomment-61631825
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does Unetbootin still work with this?

@lethalman I'd prefer if you had waited for an explicit +1 for a major change like this, since in a sense this is a regression to the bad old situation of having to maintain multiple boot loader infrastructures...
