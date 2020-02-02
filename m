From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chatterino2: fix install on macOS
Date: Sun, 02 Feb 2020 03:21:50 +0000
Message-ID: <79067.c581094157@nixpkgs.nixlore.dev>
In-Reply-To: <79067@nixpkgs.nixlore.dev>
References: <79067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79067#issuecomment-581094157
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should be able to use `wrapQtAppsHook` to not require the `nix-env` step, see https://nixos.org/nixpkgs/manual/#sec-language-qt and https://github.com/NixOS/nixpkgs/pull/54525
