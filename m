From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix some USB keyboards not working in initrd shell
Date: Sun, 13 Apr 2014 07:09:40 +0000
Message-ID: <2169.c40301233@nixpkgs.nixlore.dev>
In-Reply-To: <2169@nixpkgs.nixlore.dev>
References: <2169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2169#issuecomment-40301233
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does now include `ohci_pci`.  I don't think it did when I was running a 3.10 kernel (now I'm running 3.14).  Does the output depend on the kernel version I have when I run the script?  If that's the case, it creates a kind of chicken-and-egg problem for upgrading: I can't boot into the newer kernel to generate the new config I need.
