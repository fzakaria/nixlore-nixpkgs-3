From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] python: add pythonRemoveTestsDirHook
Date: Mon, 02 Mar 2020 16:59:24 +0000
Message-ID: <81538.c593505191@nixpkgs.nixlore.dev>
In-Reply-To: <81538@nixpkgs.nixlore.dev>
References: <81538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81538#issuecomment-593505191
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer I recently implemented the same fix for poetry2nix as a hook: https://github.com/nix-community/poetry2nix/blob/master/hooks/fixup-hook.sh.

It's better as a hook in regards to overrides.
