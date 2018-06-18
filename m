From: "cript0nauta" <cript0nauta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable initrd modules required by cryptsetup --kernel-crypto
Date: Mon, 18 Jun 2018 17:35:08 +0000
Message-ID: <42163.c398134799@nixpkgs.nixlore.dev>
In-Reply-To: <42163@nixpkgs.nixlore.dev>
References: <42163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42163#issuecomment-398134799
X-GitHub-Login: cript0nauta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been using cryptsetup with an SSD and without kernel crypto to run my entire NixOS and didn't noted any performance issues, but I agree that my patch was a temporary workaround, so enabling the crypto module would be a better solution.
