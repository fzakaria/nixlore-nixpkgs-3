From: "alapshin" <alapshin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia_x11: Vulkan functionality is broken in nixos-unstable channel
Date: Tue, 03 Sep 2019 09:57:58 +0000
Message-ID: <67997.c527391045@nixpkgs.nixlore.dev>
In-Reply-To: <67997@nixpkgs.nixlore.dev>
References: <67997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67997#issuecomment-527391045
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like problem affects native applications as well. 
vulkaninfo fails with
```
Cannot create Vulkan instance.
This problem is often caused by a faulty installation of the Vulkan driver or attempting to use a GPU that does not support Vulkan.
/build/source/vulkaninfo/vulkaninfo.c:923: failed with VK_ERROR_INCOMPATIBLE_DRIVER
```

I will update bug description to remove Steam mention because it looks like Steam is not a culprit.
