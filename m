From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plex: 1.13.9.5456 -> 1.14.0.5470
Date: Sat, 08 Dec 2018 18:55:24 +0000
Message-ID: <51608.c445481572@nixpkgs.nixlore.dev>
In-Reply-To: <51608@nixpkgs.nixlore.dev>
References: <51608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51608#issuecomment-445481572
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested it now in a simple VM with `services.plex.enable = true`, so this should be fine.

In the long term we **may** want to adopt a more intuitive structure in the resulting store path (and maybe stick everything together with `buildFHSEnv`).
