From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libagar: init at 1.5
Date: Thu, 08 Sep 2016 14:21:05 +0000
Message-ID: <18070.c245613204@nixpkgs.nixlore.dev>
In-Reply-To: <18070@nixpkgs.nixlore.dev>
References: <18070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18070#issuecomment-245613204
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want to prevent building on Hydra, use `hydraPlatforms = []`. The priority system has to do with how collisions are resolved.
