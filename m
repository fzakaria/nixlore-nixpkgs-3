From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg-server: Fix XKB_BINDIR usage.
Date: Thu, 30 Jul 2015 11:06:00 +0000
Message-ID: <8993.c126274339@nixpkgs.nixlore.dev>
In-Reply-To: <8993@nixpkgs.nixlore.dev>
References: <8993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8993#issuecomment-126274339
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, from grepping the xserver code, copying the string isn't really needed, but we can leave it there, I suppose.
