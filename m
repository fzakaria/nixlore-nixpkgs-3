From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Increase Virtualbox disk image size
Date: Sun, 04 Nov 2018 14:10:24 +0000
Message-ID: <46649.c435672903@nixpkgs.nixlore.dev>
In-Reply-To: <46649@nixpkgs.nixlore.dev>
References: <46649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46649#issuecomment-435672903
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But we don't use a VDI or VHD image by default and VBox can only resize those.
Since NixOS OVA ships with a raw disk wrapped inside a VMDK container then one would first need to convert the disk... And that is a pain.

But #49317 pushed the VM disk to a max of 50GB without changing anything to the disk format so we found a middle ground solution to this problem.

Thanks for replying, still.
