From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update Vulkan packages
Date: Fri, 22 Feb 2019 19:27:18 +0000
Message-ID: <55959.c466517105@nixpkgs.nixlore.dev>
In-Reply-To: <55959@nixpkgs.nixlore.dev>
References: <55959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55959#issuecomment-466517105
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The stable releases of spirv-* aren't used by the stable release of glslang. If we override them within glslang's expression, then downstream packages which need different overrides break, and it's not clear to me how to write a wrapper expression that's better than what I've already got here.
