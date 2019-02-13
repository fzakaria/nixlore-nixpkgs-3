From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] home-assistant: add lifx component dependencies
Date: Wed, 13 Feb 2019 19:26:38 +0000
Message-ID: <55658.c463333496@nixpkgs.nixlore.dev>
In-Reply-To: <55658@nixpkgs.nixlore.dev>
References: <55658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55658#issuecomment-463333496
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I included only `aiolifx_effects` (or `aiolifx-effects`) in the component dependencies, because `aiolifx` is a dependency, but the `lifx` components also uses the `aiolifx` directly (i.e. there are `import aiolifx` statements) so in a way it also has a direct dependency.

Should I add `aiolifx` in the component dependencies as well ?
