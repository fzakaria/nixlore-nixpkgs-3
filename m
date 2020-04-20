From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix FreeBSD support
Date: Mon, 20 Apr 2020 05:33:58 +0000
Message-ID: <81459.c616321125@nixpkgs.nixlore.dev>
In-Reply-To: <81459@nixpkgs.nixlore.dev>
References: <81459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81459#issuecomment-616321125
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Kleidukos You may also be interested in #82131, which we can use to make a *pure* freebsd stdenv by cross-building the bootstrap tools.

There is plenty to be done for #82131, and no need to set up and qemu or other things to start (let's get things building and then worry about whether they actually run!) so I hope it is relatively easy to contribute to---I certainly can use all the help I can get!
