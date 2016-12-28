From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ncurses: Create ABI-version'd libtinfo
Date: Wed, 28 Dec 2016 08:07:27 +0000
Message-ID: <21368.c269441655@nixpkgs.nixlore.dev>
In-Reply-To: <21368@nixpkgs.nixlore.dev>
References: <21368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21368#issuecomment-269441655
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The symlink points to bad target, I believe. It's `libpanelw.so` ATM. I fail to understand the intention of c826ec6 &ndash; EDIT: why attempt to link every library to libtinfo?
