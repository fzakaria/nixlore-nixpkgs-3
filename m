From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amdgpu-pro: 16.50 -> 16.60
Date: Sat, 28 Jan 2017 22:44:41 +0000
Message-ID: <22241.c275880091@nixpkgs.nixlore.dev>
In-Reply-To: <22241@nixpkgs.nixlore.dev>
References: <22241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22241#issuecomment-275880091
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far I've only tested this on linux-4.8.13 and Xorg-1.18.4.  Things to test:

- Boots on
  - [x] R9 290
  - [ ] Polaris
- [x] KMS
- [x] Xorg
- [x] x64 GL (glxgears)
- [x] x86 GL
- [x] x64 Vulkan
- [ ] x86 Vulkan
- [ ] x64 OpenCL
- [ ] x86 OpenCL
- [x] x64 VDPAU
- [ ] x86 VDPAU
