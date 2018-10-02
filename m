From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP nixos/nix-daemon: Organize buildMachine options with a submodule
Date: Tue, 02 Oct 2018 00:24:25 +0000
Message-ID: <47636.c426106566@nixpkgs.nixlore.dev>
In-Reply-To: <47636@nixpkgs.nixlore.dev>
References: <47636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47636#issuecomment-426106566
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc my other idea was to check if `types.either types.attrs (types.submodule ..)` would work to provide documentation but make no errors.
