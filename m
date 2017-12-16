From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] solvespace2x: init at 2.x
Date: Sat, 16 Dec 2017 20:56:20 +0000
Message-ID: <32651.c352211267@nixpkgs.nixlore.dev>
In-Reply-To: <32651@nixpkgs.nixlore.dev>
References: <32651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32651#issuecomment-352211267
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbogdan Thank you, I have built a NixOS 17.09 VM with [this](https://gist.github.com/a8331d4028255f4d806101d0ff496ce8) config and confirmed that Solvespace works on NixOS 17.09.

@nickbeljaev `solvespace2x` builds and runs now. However, `solvespace` package runs just as well.

> nix-env -iA nixos.solvespace -> fatal bugs in solvespace runtime, program not usable

Could you describe how to reproduce this?

> nix-build -A solvespace -> Illegal instruction in runtime start

Could you post the console output if is written to the console, or a screenshot if it happens in the GUI?
