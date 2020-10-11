From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: make all plugins optional
Date: Sun, 11 Oct 2020 22:09:14 +0000
Message-ID: <84433.c706775118@nixpkgs.nixlore.dev>
In-Reply-To: <84433@nixpkgs.nixlore.dev>
References: <84433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84433#issuecomment-706775118
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think a smaller variant of networkmanager would be useful - like having a headless system, but with NetworkManager as a network manager.

We could ensure "common desktop workloads" still work as expected by enabling the plugins from the desktop environments.
