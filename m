From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel tries to recompile when building system from nix-shell
Date: Mon, 10 Dec 2018 03:49:06 +0000
Message-ID: <51681.c445660983@nixpkgs.nixlore.dev>
In-Reply-To: <51681@nixpkgs.nixlore.dev>
References: <51681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51681#issuecomment-445660983
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a consequence I realized was possible only after submitting my PR and it was merged by then already. As a short term fix, reverting may be the way to go. As someone who works quite often on the kernel source, or on packages, I believe default shellHooks could definitely be improved for a wide range of applications (https://github.com/NixOS/nixpkgs/pull/42864). So if we had a way to modify shellHooks that play nice with the rest of nix, that would be great.
