From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Set aspell's data-dir through ASPELL_CONF in a wrapper
Date: Tue, 28 Mar 2017 22:04:45 +0000
Message-ID: <24425.c289919286@nixpkgs.nixlore.dev>
In-Reply-To: <24425@nixpkgs.nixlore.dev>
References: <24425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24425#issuecomment-289919286
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This only allows installing dicts with nix-env :-/  I have them in configuration.nix, so that will break for me. Is there no other way to fix this for non-NixOS users?

Has anyone looked into making aspell take a list of dict-dirs?
