From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pillow: Fix build on non-NixOS systems
Date: Mon, 05 Mar 2018 15:45:06 +0000
Message-ID: <36323.c370461620@nixpkgs.nixlore.dev>
In-Reply-To: <36323@nixpkgs.nixlore.dev>
References: <36323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36323#issuecomment-370461620
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix show-config` tells me `sandboxing = true` while `nix-info` tells me its disabled. Apparently I need to be a trusted user to enable sandboxing? Seems backwards to me, trust should only be needed to disable it right? If thats the case, its also a special case of https://github.com/NixOS/nix/issues/495
