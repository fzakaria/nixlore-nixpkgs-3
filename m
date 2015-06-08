From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: We need different flavors of qemu
Date: Mon, 08 Jun 2015 08:59:38 +0000
Message-ID: <8210.c109917788@nixpkgs.nixlore.dev>
In-Reply-To: <8210@nixpkgs.nixlore.dev>
References: <8210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8210#issuecomment-109917788
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree, I've wanted to add a basic QEMU variant for a while. We could even appropriate qemu_kvm for this purpose.

Indeed the only problem is interactive use of the test driver script. Perhaps we could emit different scripts for interactive and non-interactive use.

(Slightly related, I think it should be possible to drop the clang dependency. Libclc apparently also builds with gcc.)
