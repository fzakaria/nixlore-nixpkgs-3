From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cpu-freq: Try powersave if ondemand is not available
Date: Mon, 26 Dec 2016 10:23:05 +0000
Message-ID: <21423.c269196967@nixpkgs.nixlore.dev>
In-Reply-To: <21423@nixpkgs.nixlore.dev>
References: <21423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21423#issuecomment-269196967
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably figuring correct governor on install stage and setting it at hardware-configuration.nix should be a better approach (if that's possible).
