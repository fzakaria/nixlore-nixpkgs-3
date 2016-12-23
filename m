From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WIP: mesa bleeding edge
Date: Fri, 23 Dec 2016 16:02:08 +0000
Message-ID: <20454.c269010408@nixpkgs.nixlore.dev>
In-Reply-To: <20454@nixpkgs.nixlore.dev>
References: <20454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20454#issuecomment-269010408
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tracking bleeding edge llvm + mesa is important these days for good GPU support/performance.  It's the only way I can get a Vulkan driver and OpenGL 4.5 core context for my GPU, for example.

I do think it's probably a bad idea to be putting svn/git refs in nixpkgs, so how about if I just do the abstractions necessary to make this achievable via user config?

Having non-default bleeding edge configs in nixpkgs is probably worth doing in the future, but only for upstream releases, not just random commits.

I'll mark this WIP again, and do those changes next time I update.
