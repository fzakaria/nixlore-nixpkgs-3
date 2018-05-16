From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: fix stdenv.system check -- should be hostPlatform
Date: Wed, 16 May 2018 15:07:30 +0000
Message-ID: <39666.c389553288@nixpkgs.nixlore.dev>
In-Reply-To: <39666@nixpkgs.nixlore.dev>
References: <39666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39666#issuecomment-389553288
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg Ohhh you are saying that we do a `passthru` (or similar) to hide the stdenv.system the builder sees? sounds good to me. :+1:. Any way we can completely remove `stdenv.system` except for the derivation? I'd like that even more.
