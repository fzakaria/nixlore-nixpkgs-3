From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: non-nixos: Could not initialize GLX, Aborted (core dumped)
Date: Tue, 31 Mar 2020 17:07:00 +0000
Message-ID: <82959.c606755357@nixpkgs.nixlore.dev>
In-Reply-To: <82959@nixpkgs.nixlore.dev>
References: <82959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82959#issuecomment-606755357
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hum, interesting, if I run `nixGLIntel /nix/store/XXX/share/zoom-us/ZoomLauncher`, then it fails, but if I run the `nixGLIntel /nix/store/XXX/share/zoom-us/zoom` program (not the launcher) directly, then it succeeds. So I guess you're right, the problem comes from the first wrapper.

Should I still write an issue on the nixGL bug tracker?
