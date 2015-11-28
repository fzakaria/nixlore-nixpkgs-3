From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] LiveCD: Enable to create hybrid ISO without UEFI boot
Date: Sat, 28 Nov 2015 08:45:30 +0000
Message-ID: <11316.c160264890@nixpkgs.nixlore.dev>
In-Reply-To: <11316@nixpkgs.nixlore.dev>
References: <11316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11316#issuecomment-160264890
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We create old-style LiveCDs without UEFI support to boot on any system. Some systems have broken UEFI support, so we use CSM on them, because with UEFI turned on the LiveCD will not boot.
