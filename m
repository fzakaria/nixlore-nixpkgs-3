From: "neirenoir" <neirenoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulkan has stopped working altogether (amdgpu?)
Date: Mon, 03 Feb 2020 18:50:57 +0000
Message-ID: <78657.c581560657@nixpkgs.nixlore.dev>
In-Reply-To: <78657@nixpkgs.nixlore.dev>
References: <78657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78657#issuecomment-581560657
X-GitHub-Login: neirenoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, deleting `radv_builtin_shaders64` worked! Even though I already tried to delete those files before, it only worked this time. I wonder if it was because the shaders were on cache last time I tried, and now I did it after a cold boot. Either way, now Vulkan runs for real, which is great.

Thanks for the help!
