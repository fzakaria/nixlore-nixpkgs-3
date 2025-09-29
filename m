From: "exzombie" <exzombie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libGL not working on non-NixOS (without setting up)
Date: Mon, 29 Sep 2025 14:43:59 +0000
Message-ID: <9415.c3347398860@nixpkgs.nixlore.dev>
In-Reply-To: <9415@nixpkgs.nixlore.dev>
References: <9415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9415#issuecomment-3347398860
X-GitHub-Login: exzombie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Being quite unhappy with how NixGL causes issues with symbol version conflicts, I [made a package](https://github.com/exzombie/non-nixos-gpu) that creates `/run/opengl-drivers` on non-nixos systems. You need to build it using the same nixpkgs that you are using for your packages, which I plan to make easier by providing integration with Home Manager. For now, I'd like to collect some feedback on what you think about this approach. Thanks to @georgyo for the idea!
