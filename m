From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Ipmiview: 2.11.0 -> 2.12.0
Date: Fri, 16 Jun 2017 13:10:57 +0000
Message-ID: <26337.c309022347@nixpkgs.nixlore.dev>
In-Reply-To: <26337@nixpkgs.nixlore.dev>
References: <26337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26337#issuecomment-309022347
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record: I never got the KVM console to work inside the Nix package.

It has to do with library loading, something among `set LD_LIBRARY_PATH to $out`
