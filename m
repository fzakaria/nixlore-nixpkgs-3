From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wxwidgets: fix assertion using hide in destroy
Date: Wed, 01 Nov 2017 06:09:53 +0000
Message-ID: <30909.c340997072@nixpkgs.nixlore.dev>
In-Reply-To: <30909@nixpkgs.nixlore.dev>
References: <30909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30909#issuecomment-340997072
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

100&ndash;500 seems generally OK for master.  Nitpick: the patches seem non-generated, so there's no real advantage of using `fetchpatch` instead of `fetchurl`, but it doesn't really matter.
