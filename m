From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc TODO: update to 2.21 or fix security
Date: Mon, 02 Mar 2015 20:54:57 +0000
Message-ID: <6578.c76820036@nixpkgs.nixlore.dev>
In-Reply-To: <6578@nixpkgs.nixlore.dev>
References: <6578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6578#issuecomment-76820036
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, the upgrade won't be as easy as I thought. Our valgrind refuses that version, which blocks most X stuff through valgrind -> llvm  -> mesa.
