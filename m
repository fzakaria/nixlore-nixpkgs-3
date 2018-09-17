From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] AMDGPU-PRO 17.40 -> 18.03 for use with 4.18 kernel
Date: Mon, 17 Sep 2018 14:10:33 +0000
Message-ID: <46765.c422032351@nixpkgs.nixlore.dev>
In-Reply-To: <46765@nixpkgs.nixlore.dev>
References: <46765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46765#issuecomment-422032351
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some things I'll try to test:

- [x] build
- [x] kernel module + kms
- [ ] xorg
- opengl
    - [ ] 64
    - [ ] 32
- vulkan
    - [ ] 64
    - [ ] 32
- vdpau
    - [ ] 64
    - [ ] 32
- opencl
    - [ ] 64
    - [ ] 32
