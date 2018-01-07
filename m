From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] haskell infra: Fix cross compilation to work with new system
Date: Sun, 07 Jan 2018 06:44:45 +0000
Message-ID: <26799.c355803579@nixpkgs.nixlore.dev>
In-Reply-To: <26799@nixpkgs.nixlore.dev>
References: <26799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26799#issuecomment-355803579
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd you don't mind I'm hoping to land https://github.com/NixOS/nixpkgs/pull/26799 first. `stdenv.is*` is only the host platform so I'd like to move away from such a thing.
