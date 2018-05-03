From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos:release-18.03:nixos.ova.x86_64-linux is blocking the channel
Date: Thu, 03 May 2018 22:12:41 +0000
Message-ID: <39946.c386453005@nixpkgs.nixlore.dev>
In-Reply-To: <39946@nixpkgs.nixlore.dev>
References: <39946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39946#issuecomment-386453005
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good call.  From the changelog[1]:

>       ext4: add MODULE_SOFTDEP to ensure crc32c is included in the initramfs

Not quite sure what to do about that, but sure seems related :).

[1] https://lkml.org/lkml/2018/5/2/648
