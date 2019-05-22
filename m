From: "JonnyHaystack" <JonnyHaystack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install polybar with i3 support using `--arg i3Support`
Date: Wed, 22 May 2019 21:43:09 +0000
Message-ID: <61724.c494985072@nixpkgs.nixlore.dev>
In-Reply-To: <61724@nixpkgs.nixlore.dev>
References: <61724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61724#issuecomment-494985072
X-GitHub-Login: JonnyHaystack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danielakhterov I don't have those files. Maybe because my setup is different. I'm using Nix installed in a proot environment (~/.nix is mounted to /nix) and I have set `sandbox = false` in ~/.config/nix/nix.conf
I only have folders in /nix/store for packages that are installed or were used to build something that I installed
