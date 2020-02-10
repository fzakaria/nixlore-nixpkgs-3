From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc, openssl: unbreak cross eval (with minor caveats)
Date: Mon, 10 Feb 2020 15:50:29 +0000
Message-ID: <79738.c584188956@nixpkgs.nixlore.dev>
In-Reply-To: <79738@nixpkgs.nixlore.dev>
References: <79738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79738#issuecomment-584188956
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's separate in the sense of being put into a separate derivation output, `openssl.debug` in this case.
