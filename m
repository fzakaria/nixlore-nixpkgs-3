From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 77: http-client-0.6.4: 1 advisory
Date: Thu, 28 Nov 2019 18:28:38 +0000
Message-ID: <73650.c559579615@nixpkgs.nixlore.dev>
In-Reply-To: <73650@nixpkgs.nixlore.dev>
References: <73650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73650#issuecomment-559579615
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Err it was a false positive since 0.6.4 is the Haskell pkg, but we _do_ ship the [chicken egg in version 0.7.1](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/chicken/4/eggs.nix#L63) here which is vulnerable.
No idea how to update that. Friendly ping to @the-kenny and @corngood ?
