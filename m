From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: make ctrl-alt-del target configurable.
Date: Wed, 13 Jul 2016 15:14:17 +0000
Message-ID: <16911.c232387374@nixpkgs.nixlore.dev>
In-Reply-To: <16911@nixpkgs.nixlore.dev>
References: <16911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16911#issuecomment-232387374
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly enough @ckauhaus use case is also valid (we're working at the same company). Our external instrumentation for Qemu/KVM currently sends ctrl-alt-del for poweroff and we'd like to continue doing that as we're also (still) running our Gentoo stuff. I guess ACPI would work in this case generally, but looking forward to having physical servers run NixOS, too, we already have two use cases. :)
