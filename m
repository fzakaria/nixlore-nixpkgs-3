From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] vulkan / amdgpu-pro update
Date: Thu, 10 Nov 2016 01:40:09 +0000
Message-ID: <19936.c259578990@nixpkgs.nixlore.dev>
In-Reply-To: <19936@nixpkgs.nixlore.dev>
References: <19936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19936#issuecomment-259578990
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `opengl-driver[-32]` to the front of `XDG_DATA_DIRS` and `XDG_CONFIG_DIRS` seems like a good next step to me.  It feels coherent with their place in LD_LIBRARY_PATH.  I can then take the amdgpu-pro driver out of `systemPackages`.  Any concerns about that?

I do feel like `opengl-driver` is a poor name for 'things pinned to the booted kernel', but that can be discussed separately.
