From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] vulkan / amdgpu-pro update
Date: Sun, 30 Oct 2016 15:16:46 +0000
Message-ID: <19936.c257157128@nixpkgs.nixlore.dev>
In-Reply-To: <19936@nixpkgs.nixlore.dev>
References: <19936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19936#issuecomment-257157128
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat So what do you think about deploying the ICD configs to `/run/current-system/sw/share/vulkan/icd.d/amd_icd64.json` and having the loader look in there?  That's the way this currently works, but @Ralith had some concerns.

Basically, if we can make vulkan work without /run/opengl-driver, should we?
