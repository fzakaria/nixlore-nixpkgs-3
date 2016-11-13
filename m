From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] vulkan / amdgpu-pro update
Date: Sun, 13 Nov 2016 16:53:04 +0000
Message-ID: <19936.c260197704@nixpkgs.nixlore.dev>
In-Reply-To: <19936@nixpkgs.nixlore.dev>
References: <19936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19936#issuecomment-260197704
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ralith I did as you suggested to set XDG_DATA_DIRS.

I also tested this with the bleeding edge mesa radeon icd, and finds it ok, so the intel one should work as well.  I don't have hardware here to test intel or nvidia.

I'll put my mesa/llvm changes in another PR, so people can opt-in to the open source vulkan driver.
