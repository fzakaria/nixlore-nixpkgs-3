From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amdgpu-pro: 16.40 -> 16.50
Date: Thu, 29 Dec 2016 19:38:12 +0000
Message-ID: <21502.c269681797@nixpkgs.nixlore.dev>
In-Reply-To: <21502@nixpkgs.nixlore.dev>
References: <21502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21502#issuecomment-269681797
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing on an R9 290 w/ linux 4.8.13.

I tried steam (32-bit opengl), some games (64-bit opengl), vulkan demos (64-bit), vdpau (64-bit).  That all seemed to work ok.

However after that I ran glxgears, got visual corruption, and after playing with options for a bit eventually locked up the machine (unresponsive except for hw cursor).

I'd appreciate feedback from anyone who can test on other GPUs.
