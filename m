From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muvm: Detect NixOS by checking /run/current-system instead
Date: Tue, 29 Dec 2026 09:38:26 +0000
Message-ID: <608838.c8181195743@nixpkgs.nixlore.dev>
In-Reply-To: <608838@nixpkgs.nixlore.dev>
References: <608838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608838#issuecomment-8181195743
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes sense. It seems to me that `/etc/NIXOS` is probably a remnant from before we had `/etc/os-release`. We could probably just migrate most usage sites and simplify things.
