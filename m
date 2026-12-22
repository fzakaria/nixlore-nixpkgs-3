From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pipewire: auto-add requred plugins from wireplumber configs
Date: Tue, 22 Dec 2026 20:48:17 +0000
Message-ID: <605929.c7967132884@nixpkgs.nixlore.dev>
In-Reply-To: <605929@nixpkgs.nixlore.dev>
References: <605929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605929#issuecomment-7967132884
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it makes sense to put this on Pipewire's config path? It should probably just be used for the plugin lookups.
