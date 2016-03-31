From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add Caddy and its NixOS module
Date: Thu, 31 Mar 2016 15:01:54 +0000
Message-ID: <11987.c203977223@nixpkgs.nixlore.dev>
In-Reply-To: <11987@nixpkgs.nixlore.dev>
References: <11987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11987#issuecomment-203977223
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@angus-g whould `serviceConfig.AmbientCapabilities = "cap_net_bind_service";` be a simple solution for this like discussed in https://github.com/NixOS/nixpkgs/issues/11184#issuecomment-200053059 ?

privilege de-escalation is not a short-term goal for caddy.

https://caddyserver.com/blog/road-to-1_0
