From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS(?) mounts on mountpoints with spaces in the name fail
Date: Fri, 26 Oct 2018 22:49:35 +0000
Message-ID: <49019.c433563333@nixpkgs.nixlore.dev>
In-Reply-To: <49019@nixpkgs.nixlore.dev>
References: <49019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49019#issuecomment-433563333
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Duplicate of #29273.

Wrote a fix for it but do not understand how to properly write a NixOS test for this scenario.

See fix: https://github.com/NixOS/nixpkgs/compare/master...aanderse:fstab-escaping
See question asking how I can write a test for this: https://discourse.nixos.org/t/dynamically-modifying-a-machine-during-a-nixos-test/1262

Would really appreciate answers on how I can write a NixOS test for this.

NOTE: i have not tested my patch yet, as I'm waiting to test it via a NixOS test instead of manually.
