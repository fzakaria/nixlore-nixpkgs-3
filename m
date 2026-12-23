From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: System.map in kernel.dev makes external modules run depmod, breaking aggregateModules (v4l2loopback)
Date: Wed, 23 Dec 2026 20:27:32 +0000
Message-ID: <576406.c8007672075@nixpkgs.nixlore.dev>
In-Reply-To: <576406@nixpkgs.nixlore.dev>
References: <576406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576406#issuecomment-8007672075
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of 8afdcc0a429582058cfd60abb9c5a8836a4db363, there seems to be no issue with any of the following:
- `v4l2loopback` (fixed in https://github.com/NixOS/nixpkgs/pull/575861 I think)
- `VirtualBox-GuestAdditions`
- rr's `zen_workaround`

Also:
- `yt6801` seems to have been fixed in https://github.com/NixOS/nixpkgs/pull/577453

Can this issue be closed now?
