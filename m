From: "hpfr" <hpfr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issues with GNOME 3 and Nvidia EGLStream
Date: Wed, 27 Oct 2021 23:02:01 +0000
Message-ID: <75131.c953371637@nixpkgs.nixlore.dev>
In-Reply-To: <75131@nixpkgs.nixlore.dev>
References: <75131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75131#issuecomment-953371637
X-GitHub-Login: hpfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> would this still be an issue after #143028?

> And to confirm, the general problem here is EGLStreams working in Wayland environment with the NVIDIA driver (it doesn't now). That is pretty tangential to NVIDIA having a driver that supports GBM allocation and "wiring it up" (an extra piece included in #139354), and it being discoverable (whatever I send to replace #141768).

I thought the point of the new Nvidia driver was to finally move away from EGLStreams? Is EGLStreams used by the new stable driver at all?
