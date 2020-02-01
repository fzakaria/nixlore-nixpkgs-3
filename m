From: "peterzky" <peterzky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulkan has stopped working altogether (amdgpu?)
Date: Sat, 01 Feb 2020 10:16:37 +0000
Message-ID: <78657.c581015219@nixpkgs.nixlore.dev>
In-Reply-To: <78657@nixpkgs.nixlore.dev>
References: <78657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78657#issuecomment-581015219
X-GitHub-Login: peterzky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

run strace on vulkaninfo. remove $home/.cache/radv_builtin_shaders64.
