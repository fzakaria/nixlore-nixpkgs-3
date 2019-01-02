From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] WIP: EDK2, OVMF.fd: fixes for cross-compilation + dependencies + armv7l
Date: Wed, 02 Jan 2019 05:52:22 +0000
Message-ID: <53064.c450790920@nixpkgs.nixlore.dev>
In-Reply-To: <53064@nixpkgs.nixlore.dev>
References: <53064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53064#issuecomment-450790920
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general, getting this stuff right because as far as I can tell from a cursory look at the docs, the EDK 2 is trying to be package manager for cross-compilation, and doing a poor job of it. The best results would probably the larger project of ripping it shreds and replacing as much stuff with nixpkgs packages as possible, and exposing the new chunks in some sort of `edk-packages` or `tianocore-packages`.
