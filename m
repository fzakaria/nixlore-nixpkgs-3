From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-prefetch-git produces different store paths from fetchgit
Date: Wed, 04 Mar 2015 15:26:34 +0000
Message-ID: <6651.c77178021@nixpkgs.nixlore.dev>
In-Reply-To: <6651@nixpkgs.nixlore.dev>
References: <6651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6651#issuecomment-77178021
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be clear, the annoyance here is that `nix-prefetch-git` can tell me the hash of the result, but it won't actually prefetch it for a build that uses `fetchgit`, because `fetchgit` won't notice that the work has already been done.
