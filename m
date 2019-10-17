From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: nixos.configuration.abstractions: Explore
Date: Thu, 17 Oct 2019 12:30:33 +0000
Message-ID: <71120.c543151793@nixpkgs.nixlore.dev>
In-Reply-To: <71120@nixpkgs.nixlore.dev>
References: <71120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71120#issuecomment-543151793
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SRGOM to be honest, I'm not sure. The whole point of using `nix-shell` here is to use autocomplete as a discoverability tool (a replacement of proper UI). If you want to query meta-information about an option, `nixos-option` is usually enough (it shows all of these).

And also, this discloses module system internals - the thing which was avoided in docs until now. `nixos-option` is an abstraction. There are rumors that in future module system will be rewritten in C++, so these implementation details may be no longer valid.

So I dunno... I would merge, but want to hear more opinions.
