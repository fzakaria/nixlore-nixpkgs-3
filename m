From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab-runner: support multiple services
Date: Tue, 07 Apr 2020 19:53:18 +0000
Message-ID: <84139.c610588032@nixpkgs.nixlore.dev>
In-Reply-To: <84139@nixpkgs.nixlore.dev>
References: <84139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84139#issuecomment-610588032
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added examples for `services` option, built manual with `nix-build nixos/release.nix -A manualHTML.x86_64-linux` and checked that there is no display issues.
