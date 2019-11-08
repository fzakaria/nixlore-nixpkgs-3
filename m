From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document how to test packages automatically
Date: Fri, 08 Nov 2019 22:13:33 +0000
Message-ID: <73076.c552010205@nixpkgs.nixlore.dev>
In-Reply-To: <73076@nixpkgs.nixlore.dev>
References: <73076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73076#issuecomment-552010205
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is also `passthru.tests` to link to test derivations from a package.

https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes

It should be called `meta.tests` initially, but it's not possible due to technical limitations.

https://github.com/NixOS/nix/issues/2532#issuecomment-487411058
https://github.com/NixOS/nixpkgs/pull/44439
