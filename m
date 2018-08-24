From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextcloud module: init
Date: Fri, 24 Aug 2018 14:16:00 +0000
Message-ID: <44994.c415772197@nixpkgs.nixlore.dev>
In-Reply-To: <44994@nixpkgs.nixlore.dev>
References: <44994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44994#issuecomment-415772197
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We already write the autoconfig.php and override.config.php for that, and as you have noticed nextcloud modifies the config.php at various stages including initial config. IMHO how it is implemented now is the best we can get from combining static configuration from the nixos for overrides  and initial config and the dynamic configuration approach nextcloud includes.
