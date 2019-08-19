From: "maggesi" <maggesi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] boot.kernelPackages: check for conflicts
Date: Mon, 19 Aug 2019 12:53:04 +0000
Message-ID: <58207.r276536126@nixpkgs.nixlore.dev>
In-Reply-To: <58207@nixpkgs.nixlore.dev>
References: <58207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58207#pullrequestreview-276536126
X-GitHub-Login: maggesi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

A comment on BLCR: it is now very old and unsupported for modern linux kernels.  I suggest to remove it from nixos and nixpkgs.  I can do it in a subsequent PR.

Reviewed-by: maggesi <maggesi@users.noreply.github.com>
