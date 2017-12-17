From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Tidy up the Coq package sets
Date: Sun, 17 Dec 2017 07:55:42 +0000
Message-ID: <32737.c352238463@nixpkgs.nixlore.dev>
In-Reply-To: <32737@nixpkgs.nixlore.dev>
References: <32737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32737#issuecomment-352238463
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the comments. I addressed your concerns in 791776b.

Do you know if there is a way to inherit *all* attributes from a set? Currently the line `inherit (callPackage ./coq-packages.nix {}) …;` repeats all the attributes.
