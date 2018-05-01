From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: fix stdenv.system check -- should be hostPlatform
Date: Tue, 01 May 2018 13:39:37 +0000
Message-ID: <39666.c385672798@nixpkgs.nixlore.dev>
In-Reply-To: <39666@nixpkgs.nixlore.dev>
References: <39666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39666#issuecomment-385672798
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, there is no real requirement of having the `system` attribute in the builder to be same as the attribute that's reachable via `stdenv.system`.
