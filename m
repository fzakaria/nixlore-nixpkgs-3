From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heptio-ark: 0.9.4 -> 0.9.6
Date: Wed, 03 Oct 2018 18:22:56 +0000
Message-ID: <47609.c426743729@nixpkgs.nixlore.dev>
In-Reply-To: <47609@nixpkgs.nixlore.dev>
References: <47609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47609#issuecomment-426743729
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If heptio-ark never built on aarch64 that would be a solution, but in this case [it did](https://hydra.nixos.org/job/nixos/release-18.09-aarch64/nixpkgs.heptio-ark.aarch64-linux) and restricting it would be a regression.
