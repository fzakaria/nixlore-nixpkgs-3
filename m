From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next-26.11 iteration 2 - 2026-12-24
Date: Wed, 30 Dec 2026 09:11:02 +0000
Message-ID: <606832.c8216017872@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832#issuecomment-8216017872
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230091102.BCv9tAAzQKS2_-eqo958Nv_XPfXT0fcPDpkCnW4ZCn0@z>

- [x] nodejs test(s) fail(s) on i686 repeatedly
  https://hydra.nixos.org/build/358803578#tabs-buildsteps
  I suppose we just disable those somehow, or is e.g. @aduh95 interested in looking into those failures?
  https://github.com/NixOS/nixpkgs/pull/609377
