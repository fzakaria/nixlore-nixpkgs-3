From: "MMesch" <MMesch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: elasticsearch ES_HOME variable missing and runtime /nix/store access
Date: Thu, 25 Oct 2018 14:15:14 +0000
Message-ID: <49102.c433068242@nixpkgs.nixlore.dev>
In-Reply-To: <49102@nixpkgs.nixlore.dev>
References: <49102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49102#issuecomment-433068242
X-GitHub-Login: MMesch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok I see that this is setup as a nixos service:

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/search/elasticsearch.nix#L140-L193

any chance to start this on another system?
