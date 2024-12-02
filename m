From: "eblume" <eblume@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unit -.mount is masked.
Date: Mon, 02 Dec 2024 23:32:52 +0000
Message-ID: <75233.c2513194583@nixpkgs.nixlore.dev>
In-Reply-To: <75233@nixpkgs.nixlore.dev>
References: <75233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75233#issuecomment-2513194583
X-GitHub-Login: eblume
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just hit the same and concur with @View-my-Git-Lab-krafi  -- the issue that caused me to run in to this was from `nixos-rebuild switch` while leaving gparted running. Closing gparted fixed the issue.
