From: "SaltedFishesNG" <SaltedFishesNG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cryptsetup: make systemd token modules discoverable
Date: Mon, 06 Jul 2026 10:38:48 +0000
Message-ID: <487497.c4891828387@nixpkgs.nixlore.dev>
In-Reply-To: <487497@nixpkgs.nixlore.dev>
References: <487497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487497#issuecomment-4891828387
X-GitHub-Login: SaltedFishesNG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260706103848.21txRXw49wgdpjreSRUdNucZJ-GiRXWIvVN9xXyZiew@z>

I don't know https://github.com/NixOS/nixpkgs/commit/ccc474fdb4007ac2788533b50ec26740d47e9a56#diff-a284772b505bd573f834b58591d380128545257d9e02601dbe112548526c8710L350 Why change `(lib.getDev cryptsetup.dev)` to `cryptsetup`.

And there is currently no cache. I will wait until systemd v261 appears in nixos-unstable before testing it, So I'm marking this a draft.
