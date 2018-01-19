From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-vendor: Build from source using carnix
Date: Fri, 19 Jan 2018 10:34:31 +0000
Message-ID: <33980.c358928334@nixpkgs.nixlore.dev>
In-Reply-To: <33980@nixpkgs.nixlore.dev>
References: <33980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33980#issuecomment-358928334
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, good point, indeed it's used for fixed-output derivations. But forcing a  `nix-build --check` indeed shows it works on aarch64.
