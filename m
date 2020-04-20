From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adding a host to the `serverAliases` does not cause a refetch of the let's encrypt certificate.
Date: Mon, 20 Apr 2020 13:10:36 +0000
Message-ID: <85437.c616542647@nixpkgs.nixlore.dev>
In-Reply-To: <85437@nixpkgs.nixlore.dev>
References: <85437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85437#issuecomment-616542647
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to me that `serverAliases` was intended to be taken care of by

https://github.com/NixOS/nixpkgs/blob/2a6c9b13c0f55301ed96b865cf64b3a1fd3d108f/nixos/modules/services/web-servers/nginx/default.nix#L744
