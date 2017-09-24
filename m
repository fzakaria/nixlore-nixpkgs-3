From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: Docker runv (hypercontainer)
Date: Sun, 24 Sep 2017 10:06:10 +0000
Message-ID: <29713.c331699944@nixpkgs.nixlore.dev>
In-Reply-To: <29713@nixpkgs.nixlore.dev>
References: <29713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29713#issuecomment-331699944
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basic runv is working with QEMU as driver.
 
 I need to do some further tests on a machine with hardware virtualization to see if kvm and libvirt are working too.

I didn't have a look at the xen driver yet. Not sure if anybody is interested in it.
