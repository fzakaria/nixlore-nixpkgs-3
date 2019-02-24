From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.requests: update base16 hash to more conventional base32 hash
Date: Sun, 24 Feb 2019 22:28:48 +0000
Message-ID: <55468.c466824178@nixpkgs.nixlore.dev>
In-Reply-To: <55468@nixpkgs.nixlore.dev>
References: <55468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55468#issuecomment-466824178
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have any objections but feel like this is simply not worth the hassle. Why make a change if the current situation works perfectly fine? It might even break peoples' patches. What we can agree upon is to use base32 hashes in the future.
