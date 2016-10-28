From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] vulkan / amdgpu-pro update
Date: Fri, 28 Oct 2016 02:59:59 +0000
Message-ID: <19936.c256824814@nixpkgs.nixlore.dev>
In-Reply-To: <19936@nixpkgs.nixlore.dev>
References: <19936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19936#issuecomment-256824814
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that's what I meant.  I always figured `/run/opengl-driver` was a bit of a hack that could be retired if something like glvnd was supported by all drivers.  I'm also a bit fuzzy on this, but a similar situation must exist with other ICDs like vdpau, opencl.

Maybe @vcunat can comment?
