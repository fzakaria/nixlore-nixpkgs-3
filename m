From: "clacke" <clacke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recursive nix?
Date: Fri, 26 Oct 2018 20:32:42 +0000
Message-ID: <34284.c433534928@nixpkgs.nixlore.dev>
In-Reply-To: <34284@nixpkgs.nixlore.dev>
References: <34284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34284#issuecomment-433534928
X-GitHub-Login: clacke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sjmackenzie Wow, ok, cool. Putting the Nix store in the build directory makes Nix like any other command. Makes sense. Won't be useful for actually running recursive Nix, but in our case we're not actually doing that on purpose. In whatever way we're accidentally running Nix, this could possibly be used to work around it.
