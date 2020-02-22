From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim fails to build in latest nixos-unstable
Date: Sat, 22 Feb 2020 11:28:14 +0000
Message-ID: <80750.c589947112@nixpkgs.nixlore.dev>
In-Reply-To: <80750@nixpkgs.nixlore.dev>
References: <80750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80750#issuecomment-589947112
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alexameen master or nixos-unstable (the latter only works since https://hydra.nixos.org/build/113377581)? Anyway, I just tested it on nixos-unstable and it does now build on my NixOS setup. If it still fails on yours that's probably due to something else (overlays, overrides, etc.). Feel free to open a new issue with additional information if it's still a problem.
