From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS for Pentesting Overview
Date: Tue, 10 Mar 2020 07:47:52 +0000
Message-ID: <81418.c596948875@nixpkgs.nixlore.dev>
In-Reply-To: <81418@nixpkgs.nixlore.dev>
References: <81418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81418#issuecomment-596948875
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I packaged dex2jar in for my nur repo ( `nix-shell -p pkgs.nur.repos.makefu.dex2jar` ) https://github.com/makefu/nur-packages/blob/master/dex2jar/default.nix 

There is also `drozer` ( https://github.com/makefu/nur-packages/blob/master/drozer/default.nix ) and `beef` ( https://github.com/makefu/nur-packages/tree/master/beef ) however i am unsure how far i went to package these tools and if all functionality is working. They seem to build at least.

maybe we are lucky with other packages in NUR.
