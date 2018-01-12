From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amdgpu-pro: 17.10 -> 17.40
Date: Fri, 12 Jan 2018 04:19:16 +0000
Message-ID: <33685.c357139369@nixpkgs.nixlore.dev>
In-Reply-To: <33685@nixpkgs.nixlore.dev>
References: <33685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33685#issuecomment-357139369
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added the `xreallocarray` hack I described here: https://github.com/NixOS/nixpkgs/issues/33619#issuecomment-356991967

I now have a working xserver.

Tested software:
- [x] xorgserver
- [x] OpenGL (glxgears, factorio)
- [x] Vulkan (sdk smoketest)
- [ ] OpenCL
- [x] VDPAU (mpv)
- [x] OpenGL 32bit (glxgears)
- [x] Vulkan 32bit (sdk smoketest)
- [ ] OpenCL 32bit
- [x] VDPAU 32bit (mpv)

Hardware:
- [x] R9 290
- [ ] More GPUS

I need to go to bed, but if anyone can try it and give test results for the stuff above, that would be great.
