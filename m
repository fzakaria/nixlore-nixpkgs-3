From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: radeon icd and libvulkan_radeon not in the drivers derivation
Date: Thu, 15 Feb 2018 19:27:50 +0000
Message-ID: <35010.c366035282@nixpkgs.nixlore.dev>
In-Reply-To: <35010@nixpkgs.nixlore.dev>
References: <35010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35010#issuecomment-366035282
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-shell -p mesa_noglu vulkan-loader --run "vulkaninfo"

```

Works on master!
