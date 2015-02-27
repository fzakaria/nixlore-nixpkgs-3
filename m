From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Build qemu-vm without KVM. Require KVM only for execution of VM.
Date: Fri, 27 Feb 2015 20:56:53 +0000
Message-ID: <6498.c76470263@nixpkgs.nixlore.dev>
In-Reply-To: <6498@nixpkgs.nixlore.dev>
References: <6498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6498#issuecomment-76470263
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And I meant KVM enabled system/host. So the idea is to be able to build the VM in a non-KVM-enabled system. I ran into that problem when I was working on a Xen-enabled system where the KVM related modules were not loaded or not available.
