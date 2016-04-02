From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] A couple of vulkan utilities
Date: Sat, 02 Apr 2016 19:58:39 +0000
Message-ID: <14404.c204790486@nixpkgs.nixlore.dev>
In-Reply-To: <14404@nixpkgs.nixlore.dev>
References: <14404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14404#issuecomment-204790486
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With 358.16 on NixOS I get

```
===========
VULKAN INFO
===========

Vulkan API Version: 1.0.7

Cannot create Vulkan instance.
/tmp/nix-build-vulkan-loader-1.0.7.0.drv-0/Vulkan-LoaderAndValidationLayers-cd99e567ae76ae6a6900b80b2c8f6031a194003a-src/demos/vulkaninfo.c:633: failed with VK_ERROR_INCOMPATIBLE_DRIVER
```

Apparently it's a too old driver.
