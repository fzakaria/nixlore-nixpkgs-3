From: "Zer0-" <Zer0-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: e1000e doesn't build for kernels newer than 3.14.58
Date: Sun, 28 Feb 2016 01:49:51 +0000
Message-ID: <12515.c189763259@nixpkgs.nixlore.dev>
In-Reply-To: <12515@nixpkgs.nixlore.dev>
References: <12515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12515#issuecomment-189763259
X-GitHub-Login: Zer0-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You just need to specify e1000e as one the boot.kernelModule option entries and it should work. You might need to reboot.
