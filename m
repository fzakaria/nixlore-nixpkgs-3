From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnat: init at 9
Date: Sun, 02 Jun 2019 15:46:07 +0000
Message-ID: <62314.c498042320@nixpkgs.nixlore.dev>
In-Reply-To: <62314@nixpkgs.nixlore.dev>
References: <62314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62314#issuecomment-498042320
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assumed that if the gentoo gnatboot could be used to build _some_ gnat version that's not too old, that one should hopefully be sufficiently new to build gnat9 and hopefully even some future versions.  (I tried 6 first for greater ease of modifications ATM due to gcc6 not being in stdenv bootstrap.)
