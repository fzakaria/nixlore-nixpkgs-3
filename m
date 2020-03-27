From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [discussion] shared yarnPackages.nix to reduce evaluation overhead
Date: Fri, 27 Mar 2020 14:33:39 +0000
Message-ID: <83499.c605033559@nixpkgs.nixlore.dev>
In-Reply-To: <83499@nixpkgs.nixlore.dev>
References: <83499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83499#issuecomment-605033559
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding yarn support to node2nix would be one solution: https://github.com/svanderburg/node2nix/pull/28
Than we can also share the information with npm packages as well, while preserving the correct dependency tree that yarn provides.
cc @svanderburg what do you think about that?
