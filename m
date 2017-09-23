From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wip: amdgpu-pro update
Date: Sat, 23 Sep 2017 14:32:09 +0000
Message-ID: <29698.c331639428@nixpkgs.nixlore.dev>
In-Reply-To: <29698@nixpkgs.nixlore.dev>
References: <29698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29698#issuecomment-331639428
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, fixed.  So far I've tested:

* xorg 1.19
* opengl (glxgears etc)
* vdpau (mpv)

I haven't got around to testing the 32-bit stuff, opencl, or vulkan, so if you verify any of those, let me know.

Make sure you are using the custom 4.10 kernel it provides.  It won't work without `KALLSYMS_ALL y`.
