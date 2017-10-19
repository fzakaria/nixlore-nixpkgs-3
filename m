From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] linuxkit-builder
Date: Thu, 19 Oct 2017 20:58:41 +0000
Message-ID: <29628.c338036045@nixpkgs.nixlore.dev>
In-Reply-To: <29628@nixpkgs.nixlore.dev>
References: <29628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29628#issuecomment-338036045
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yurrriq You have to configure distributed builds in the daemon service including known_hosts, etc. Nix 1.12 (https://github.com/NixOS/nix/commit/1a68710d4dff609bbaf61db3e17a2573f0aadf17) has a flag to dynamically set builders from the client (for a trusted user).
