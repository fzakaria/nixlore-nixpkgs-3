From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Amdgpu driver with newest kernel has no display at all
Date: Fri, 03 Aug 2018 19:14:07 +0000
Message-ID: <44183.c410349823@nixpkgs.nixlore.dev>
In-Reply-To: <44183@nixpkgs.nixlore.dev>
References: <44183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44183#issuecomment-410349823
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel does clearing the shader cache fix mesa 18.1 for you?

@vcunat I like the idea of keeping multiple versions, but we'll still have to deal with the cache problem, or people will end up breaking their existing system configurations.

I'll try to find some time over the weekend to figure out how the cache works.
