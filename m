From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libGL not working on non-NixOS (without setting up)
Date: Fri, 31 May 2019 17:41:11 +0000
Message-ID: <9415.c497798762@nixpkgs.nixlore.dev>
In-Reply-To: <9415@nixpkgs.nixlore.dev>
References: <9415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9415#issuecomment-497798762
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there! I [packaged](https://github.com/NixOS/nixpkgs/pull/62300) an OpenGL application with Nix. It's working well on NixOS, but now I would like to distribute it as an AppImage with [nix-bundle](https://github.com/matthewbauer/nix-bundle). I successfully generated the image and I can run it on Ubuntu 18, but it rapidly fails with a GLX error from GLFW (same thing if I install Nix and import the closure). I tried all of the above hacks without any success. Is there any chance I can get it running outside of NixOS without root access (so I can easily distribute it)? Maybe I could bundle `nixGL`?
