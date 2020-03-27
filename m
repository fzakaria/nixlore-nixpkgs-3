From: "wkral" <wkral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wofi: 1.1 -> 1.1.2 + fix
Date: Fri, 27 Mar 2020 21:26:44 +0000
Message-ID: <83283.c605322221@nixpkgs.nixlore.dev>
In-Reply-To: <83283@nixpkgs.nixlore.dev>
References: <83283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83283#issuecomment-605322221
X-GitHub-Login: wkral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried updating after this was merged, and I'm getting a hash mismatch for the patch that is being downloaded.

> `hash mismatch in fixed-output derivation '/nix/store/09zwrqy73k1dfwpprmp9w78hx45pq5wj-1cbddafac3806afb203940c029e78ce8390d8f49':
  wanted: sha256:18960y9ajilrwwl6mjnrh6wj0sm4ivczmacck36p2dj9xd0n8vkh
  got:    sha256:1n4jpmh66p7asjhj0z2s94ny91lmaq4hhh2356nj406vlqr15vbb`

I wonder is it possible that it changed at the location? Or something else going on?
