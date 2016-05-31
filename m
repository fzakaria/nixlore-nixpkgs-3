From: "auntieNeo" <auntieNeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emscripten SSL: CERTIFICATE_VERIFY_FAILED
Date: Tue, 31 May 2016 19:32:31 +0000
Message-ID: <15873.c222795402@nixpkgs.nixlore.dev>
In-Reply-To: <15873@nixpkgs.nixlore.dev>
References: <15873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15873#issuecomment-222795402
X-GitHub-Login: auntieNeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Update

I don't think this is a bug at all. The emcc command works just fine outside of my `--pure` nix shell environment. Does anyone know which package I need in my environment for the certs in urllib2 to work? The `nixos.cacert` package doesn't seem to work.

Sorry for the bunk bug report. Maybe the emscripten package just needs another propagated build input.
