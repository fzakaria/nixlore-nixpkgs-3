From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use builtins.unsafeGetAttrPos or similar to provide better module system locations
Date: Wed, 10 Aug 2016 17:56:30 +0000
Message-ID: <15417.c238949185@nixpkgs.nixlore.dev>
In-Reply-To: <15417@nixpkgs.nixlore.dev>
References: <15417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15417#issuecomment-238949185
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds like an interesting idea.  Otherwise, there is `key` top-level attribute of each module to handle cases where we might want to have a cleaner name when the modules are defined in other locations.
