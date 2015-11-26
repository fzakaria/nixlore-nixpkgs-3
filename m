From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Composable docker images with Nix
Date: Thu, 26 Nov 2015 00:04:44 +0000
Message-ID: <11156.c159762730@nixpkgs.nixlore.dev>
In-Reply-To: <11156@nixpkgs.nixlore.dev>
References: <11156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11156#issuecomment-159762730
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I added a `fetchFromRegistry`, but it seems docker hub returns non-deterministic json metadata: https://github.com/docker/hub-feedback/issues/488

Hope they will tell me that only happens with empty tars so we may add some workaround...... :( Or maybe it's my fault.

This feature would allow to layer nix stuff on top of e.g. debian or other random docker images, fetching images directly from nix instead of downloading them first locally.
