From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: Enable make check
Date: Wed, 19 Feb 2014 19:19:05 +0000
Message-ID: <1753.c35536710@nixpkgs.nixlore.dev>
In-Reply-To: <1753@nixpkgs.nixlore.dev>
References: <1753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1753#issuecomment-35536710
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, any idea about the test errors? http://hydra.nixos.org/build/9141733

For me the qv8q... path built fine (64-bit). I didn't test 32zp... (32-bit) before pushing and now it gives the same error. All are chrooted builds, so I don't see what else could affect it.
