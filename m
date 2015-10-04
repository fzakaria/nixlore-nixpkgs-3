From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Major update mesa and bump llvm forward
Date: Sun, 04 Oct 2015 18:09:38 +0000
Message-ID: <10162.c145370346@nixpkgs.nixlore.dev>
In-Reply-To: <10162@nixpkgs.nixlore.dev>
References: <10162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10162#issuecomment-145370346
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried atop #7117 with a 4.1 kernel: "ati" on my desktop looks fine but "nouveau" won't work anymore on my notebook ("nvidia" is fine). It might be just some HW-specific bug. I could see no (relevant) error in the logs at all, and the KMS console was OK (in both cases).
