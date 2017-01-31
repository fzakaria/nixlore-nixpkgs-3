From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amdgpu-pro: 16.50 -> 16.60
Date: Tue, 31 Jan 2017 23:39:20 +0000
Message-ID: <22241.c276529345@nixpkgs.nixlore.dev>
In-Reply-To: <22241@nixpkgs.nixlore.dev>
References: <22241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22241#issuecomment-276529345
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@plchldr I've updated it so it will use 4.8 (as long as you don't override kernelPackages in your config).  Could you give it a shot?  GL and vulkan are working ok for me.

@vcunat I reverted the change that removed 4.8, and set kernelPackages in the driver module.  What do you think of this approach?
