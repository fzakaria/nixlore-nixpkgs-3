From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Build qemu-vm without KVM. Require KVM only for execution of VM.
Date: Fri, 27 Feb 2015 11:46:51 +0000
Message-ID: <6498.c76382935@nixpkgs.nixlore.dev>
In-Reply-To: <6498@nixpkgs.nixlore.dev>
References: <6498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6498#issuecomment-76382935
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@falsifian, thanks for reviewing the PR. The problem that I tried to solve is that currently you have to have qemu-kvm available to _build_ the VM. By taking the non-kvm version of qemu for building the VM, qemu-kvm is only needed for actually running the VM.
