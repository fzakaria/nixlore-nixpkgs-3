From: "nshalman" <nshalman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: make iso network bootable
Date: Fri, 01 Apr 2016 13:38:43 +0000
Message-ID: <2100.c204399181@nixpkgs.nixlore.dev>
In-Reply-To: <2100@nixpkgs.nixlore.dev>
References: <2100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2100#issuecomment-204399181
X-GitHub-Login: nshalman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a similar use case, but for a small stripped down system, and I was thinking that it might be interesting to just embed the squashfs inside the initrd. Once the kernel and initrd have been downloaded over the network the system would have everything it needs to boot. If anyone has the time to help me implement that I'd appreciate it.
