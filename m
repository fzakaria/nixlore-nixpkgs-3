From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xen-4.8: update changed patch hash
Date: Fri, 11 Aug 2017 18:16:51 +0000
Message-ID: <28045.c321883543@nixpkgs.nixlore.dev>
In-Reply-To: <28045@nixpkgs.nixlore.dev>
References: <28045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28045#issuecomment-321883543
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new patch says:

    v2: Add QEMU_PACKED to fix handling 32-bit guests by 64-bit qemu.

and changes the following line

    +                  struct blkif_response QEMU_PACKED)

LGTM.
