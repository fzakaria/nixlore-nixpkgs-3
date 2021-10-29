From: "dermetfan" <dermetfan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash vs bashInteractive not discoverable
Date: Fri, 29 Oct 2021 07:26:32 +0000
Message-ID: <59209.c954495104@nixpkgs.nixlore.dev>
In-Reply-To: <59209@nixpkgs.nixlore.dev>
References: <59209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59209#issuecomment-954495104
X-GitHub-Login: dermetfan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@l0b0 It's bash [with readline](https://github.com/NixOS/nixpkgs/blob/master/pkgs/shells/bash/5.1.nix#L54). The bash NixOS module is [always enabled](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/bash/bash.nix#L114) and `bashInteractive` is set to your [default user shell](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/bash/bash.nix#L201).
