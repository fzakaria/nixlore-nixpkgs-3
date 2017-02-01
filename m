From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amdgpu-pro: 16.50 -> 16.60
Date: Wed, 01 Feb 2017 13:50:36 +0000
Message-ID: <22241.c276661521@nixpkgs.nixlore.dev>
In-Reply-To: <22241@nixpkgs.nixlore.dev>
References: <22241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22241#issuecomment-276661521
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've looked through AMDGPU-PRO as I've touched graphics drivers lately and was interested how things are on AMD side. I noticed that Vulkan ICDs contain paths like `/opt/amdgpu-pro/lib/i386-linux-gnu/amdvlk32.so`. Those should probably be patched (not sure how it works like this).
