From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rework iso boot: Use only grub2 and make it easer to add boot menu items
Date: Tue, 20 Oct 2020 16:13:15 +0000
Message-ID: <83585.c712965116@nixpkgs.nixlore.dev>
In-Reply-To: <83585@nixpkgs.nixlore.dev>
References: <83585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83585#issuecomment-712965116
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> copytoram option doesn't boot on both UEFI and Legacy boot (see imgur.com/a/qx1JrDt).

there's a "no space left" error so it's possible that the image is a bit bigger and therefore there's not enough ram.
