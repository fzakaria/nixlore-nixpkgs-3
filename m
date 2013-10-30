From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libusb1: avoid -lgcc_s on darwin
Date: Wed, 30 Oct 2013 17:59:56 +0000
Message-ID: <1151.c27419419@nixpkgs.nixlore.dev>
In-Reply-To: <1151@nixpkgs.nixlore.dev>
References: <1151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1151#issuecomment-27419419
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I didn't know that our gccApple doesn't have/need libgcc_s.
