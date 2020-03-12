From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/graphite: delete.
Date: Thu, 12 Mar 2020 01:31:56 +0000
Message-ID: <82371.c597961917@nixpkgs.nixlore.dev>
In-Reply-To: <82371@nixpkgs.nixlore.dev>
References: <82371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82371#issuecomment-597961917
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks Jon!

Note, this does _not_ remove Django from Nix/NixOS. We're still shipping 2 more recent versions of Django that are still maintained (by both upstream and nixpkgs). This is only removing the EOL Django 1.8.
