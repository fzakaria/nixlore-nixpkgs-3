From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amdgpu-pro: 16.50 -> 16.60
Date: Mon, 30 Jan 2017 18:51:01 +0000
Message-ID: <22241.c276153699@nixpkgs.nixlore.dev>
In-Reply-To: <22241@nixpkgs.nixlore.dev>
References: <22241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22241#issuecomment-276153699
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@plchldr Well I've never seen anything like that.  Someone on Arch said he needed to set `amdgpu.dc=0` in kernel flags to get tty, but he still had the same crash in Xorg.

I'm thinking it's something like an incompatibility between the amdgpu-pro libdrm and linux-4.9 drm syscalls?
