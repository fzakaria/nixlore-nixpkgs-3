From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextpnr does not build on Darwin
Date: Sun, 01 Sep 2019 22:55:34 +0000
Message-ID: <67898.c526960292@nixpkgs.nixlore.dev>
In-Reply-To: <67898@nixpkgs.nixlore.dev>
References: <67898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67898#issuecomment-526960292
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does actually build for me on my macos 10.13 machine, but if some systems complain we're missing the opengl framework it should be as simple as providing it with `darwin.apple_sdk.frameworks.OpenGL`.
