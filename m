From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 61: jasper-2.0.14: 1 advisory
Date: Thu, 12 Mar 2020 05:24:44 +0000
Message-ID: <55388.c598012826@nixpkgs.nixlore.dev>
In-Reply-To: <55388@nixpkgs.nixlore.dev>
References: <55388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55388#issuecomment-598012826
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, jasper is now marked vulnerable.

jasper is abandoned upstream, so I think we should remove it from Nix. How long do we wait between marking vulnerable and attempting to remove? (and seeing what breaks)
