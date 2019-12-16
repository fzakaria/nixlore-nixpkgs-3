From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Module system improvements for NixOS as a submodule
Date: Mon, 16 Dec 2019 00:05:02 +0000
Message-ID: <75031.c565861595@nixpkgs.nixlore.dev>
In-Reply-To: <75031@nixpkgs.nixlore.dev>
References: <75031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75031#issuecomment-565861595
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst I think separating the container options from NixOS options is cleaner, because they're like on a higher level than just a standard NixOS configuration. Similarly I'd like for nixops to not use `deployment.*` NixOS options for what really are nixops options. Also, doing it this way makes backwards compatibility easier.
