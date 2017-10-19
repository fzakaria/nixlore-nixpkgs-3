From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of `selfNativeBuildInput`
Date: Thu, 19 Oct 2017 19:02:00 +0000
Message-ID: <30587.c338005491@nixpkgs.nixlore.dev>
In-Reply-To: <30587@nixpkgs.nixlore.dev>
References: <30587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30587#issuecomment-338005491
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is defined in the cross adapter in `pkgs/stdenv/adapters.nix`.

Yeah, I want to get rid of `selfNativeBuildInput`, like `crossAttrs` (https://github.com/NixOS/nixpkgs/issues/33302). It's pointless.
