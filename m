From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS don't use CPUs full potential
Date: Sun, 01 May 2022 14:18:03 +0000
Message-ID: <67113.c1114250963@nixpkgs.nixlore.dev>
In-Reply-To: <67113@nixpkgs.nixlore.dev>
References: <67113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67113#issuecomment-1114250963
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have finally solved the mystery. The BIOS version my mainboard came with did not support the CPU!

Later updates have:

>Support of future 9th Generation Intel® Core™ processors

Interesting it worked at all and that i only had issues on NixOS, not other Linux or Windows.
