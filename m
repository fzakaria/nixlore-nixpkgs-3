From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running NixOS inside Docker
Date: Tue, 30 Apr 2019 05:52:17 +0000
Message-ID: <2878.c487828277@nixpkgs.nixlore.dev>
In-Reply-To: <2878@nixpkgs.nixlore.dev>
References: <2878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2878#issuecomment-487828277
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Robert has built Arion, docker-compose integration with Nix that can run in containers:

- plain commands using Nix/Nixpkgs
- single systemd units from NixOS
- full NixOS
- docker hub image

[I've refreshed README today, would love some feedback](https://github.com/hercules-ci/arion)
