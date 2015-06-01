From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtmpdump_gnutls: add missing lib nettle & use git date format
Date: Mon, 01 Jun 2015 11:16:00 +0000
Message-ID: <8112.c107403158@nixpkgs.nixlore.dev>
In-Reply-To: <8112@nixpkgs.nixlore.dev>
References: <8112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8112#issuecomment-107403158
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I see the drop of propagation was fine, as `$[gnutls}/include/*` don't mention nettle at all.
