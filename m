From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Introduce virtualisation.libvirtd.qemuOvmf.
Date: Mon, 08 May 2017 11:52:29 +0000
Message-ID: <25397.c299846634@nixpkgs.nixlore.dev>
In-Reply-To: <25397@nixpkgs.nixlore.dev>
References: <25397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25397#issuecomment-299846634
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As noted above, libvirt copies the firmware configured in qemu.conf. A global writable nvram image that's shared among all your VMs wouldn't work for libvirt, which is inherently about managing multiple VMs.
