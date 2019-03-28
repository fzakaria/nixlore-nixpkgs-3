From: "zarelit" <zarelit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable initrd modules required by cryptsetup --kernel-crypto
Date: Thu, 28 Mar 2019 21:49:12 +0000
Message-ID: <42163.c477783985@nixpkgs.nixlore.dev>
In-Reply-To: <42163@nixpkgs.nixlore.dev>
References: <42163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42163#issuecomment-477783985
X-GitHub-Login: zarelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `disable-kernel-crypto` option also breaks the feature of `cryptsetup benchmark` that can be used when installing nixos to reason about the speed of disk encryption
