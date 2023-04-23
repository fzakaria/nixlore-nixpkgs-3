From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package darling
Date: Sun, 23 Apr 2023 14:55:02 +0000
Message-ID: <38628.c1519086154@nixpkgs.nixlore.dev>
In-Reply-To: <38628@nixpkgs.nixlore.dev>
References: <38628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38628#issuecomment-1519086154
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The darling build will come with kernel modules. It would need someone with kernel-packaging experience to pack it into Nixpkgs.

It seems that they now use `darling_server` instead of the kernel module. This would make packaging easier.

https://docs.darlinghq.org/internals/basics/system-call-emulation.html?highlight=kernel%20module#introduction
