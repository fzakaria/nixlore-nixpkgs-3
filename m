From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] A couple of vulkan utilities
Date: Fri, 08 Apr 2016 13:17:15 +0000
Message-ID: <14404.c207428162@nixpkgs.nixlore.dev>
In-Reply-To: <14404@nixpkgs.nixlore.dev>
References: <14404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14404#issuecomment-207428162
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos 16.03

I have a NVIDIA Corporation GK107M [GeForce GT 750M Mac Edition] and got the following output:

```
===========
VULKAN INFO
===========

Vulkan API Version: 1.0.7

Cannot create Vulkan instance.
/tmp/nix-build-vulkan-loader-1.0.7.0.drv-0/Vulkan-LoaderAndValidationLayers-cd99e567ae76ae6a6900b80b2c8f6031a194003a-src/demos/vulkaninfo.c:633: failed with VK_ERROR_INCOMPATIBLE_DRIVER

```
