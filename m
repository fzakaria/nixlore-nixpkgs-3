From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [steam] Steam Remote Play Together no longer works; libtier0_s.so missing
Date: Fri, 30 Apr 2021 22:13:43 +0000
Message-ID: <86257.c830428109@nixpkgs.nixlore.dev>
In-Reply-To: <86257@nixpkgs.nixlore.dev>
References: <86257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86257#issuecomment-830428109
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think that would require removing the `dontRecurseIntoAttrs` on `steamPackages`?

I already added the ability for it to be able to update itself in https://github.com/NixOS/nixpkgs/commit/e6bf8328806f19f8025bba23732117f7c2fb262d I just forgot about `nixpkgs-update` only caring about packages that it can query through `nix-env -qa` :)
