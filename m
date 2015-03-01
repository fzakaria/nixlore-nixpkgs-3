From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Build qemu-vm without KVM. Require KVM only for execution of VM.
Date: Sun, 01 Mar 2015 21:20:36 +0000
Message-ID: <6498.c76631492@nixpkgs.nixlore.dev>
In-Reply-To: <6498@nixpkgs.nixlore.dev>
References: <6498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6498#issuecomment-76631492
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In addition to the above, could you add a comment explaining that you use non-KVM qemu to build the disk image so that the expression can evaluate on systems without KVM? Otherwise some helpful person might come along later and change it back to qemu_kvm in order to make the closure smaller :-)
