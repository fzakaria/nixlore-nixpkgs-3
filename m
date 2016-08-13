From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Hardened compiler flags by default
Date: Sat, 13 Aug 2016 14:01:04 +0000
Message-ID: <12895.c239622282@nixpkgs.nixlore.dev>
In-Reply-To: <12895@nixpkgs.nixlore.dev>
References: <12895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12895#issuecomment-239622282
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PIC != PIE :smile: 

Disabling PIC on broadcom_sta is missing, fix is coming with my next push. PIC is not supported for kernel modules.
