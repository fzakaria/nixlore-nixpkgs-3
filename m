From: "tolbrino" <tolbrino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlangR23: init at 23.0.2
Date: Wed, 03 Jun 2020 13:12:35 +0000
Message-ID: <87738.c638187648@nixpkgs.nixlore.dev>
In-Reply-To: <87738@nixpkgs.nixlore.dev>
References: <87738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87738#issuecomment-638187648
X-GitHub-Login: tolbrino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So I've updated to Erlang 23.0.2 now.
> Additionally I've now running WSL2 with Nix so I can better test my updates.
> 
> But sadly `nix-build -A erlang` already runs since some hours...
> Can somebody guide what to do to test pkg updates like this in a fast reliable way?

Nice additon, the build works for me. I've made a PR for your changes to enable parallel builds as well. The single core builds are certainly a reason for the long build times. See https://github.com/cw789/nixpkgs/pull/1
