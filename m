From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Sun, 22 Mar 2020 17:09:53 +0000
Message-ID: <82920.c602240872@nixpkgs.nixlore.dev>
In-Reply-To: <82920@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#issuecomment-602240872
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for review guys, pushed version that addresses some comments:
* store secrets in `/var/lib/jitsi-meet`
* use `enableWelcomePage = true` in default config, add it to examples
* `enableFirewall` now uses ports from `cfg.videobridge.config`
* `mkDefault` for nginx and prosody configuration

PTAL

Gonna attempt to build jitsi-meet from source again now.
