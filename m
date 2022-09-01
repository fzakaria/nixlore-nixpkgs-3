From: "apppppppple" <apppppppple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Blender segfaults on start
Date: Thu, 01 Sep 2022 01:09:18 +0000
Message-ID: <75868.c1233615308@nixpkgs.nixlore.dev>
In-Reply-To: <75868@nixpkgs.nixlore.dev>
References: <75868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75868#issuecomment-1233615308
X-GitHub-Login: apppppppple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ben0x539 also encountering that issue, setting `hardware.opengl.extraPackages = [ pkgs.mesa.drivers ];` and installing blender through my nix config instead of through nix-shell seemed to fix the problem. [https://nixos.wiki/wiki/OpenGL]() might be relevant.
