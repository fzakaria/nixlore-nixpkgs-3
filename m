From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix fails to cross-compile for armv7 due to it using cross-compiled perl during the build
Date: Sun, 28 Jan 2018 19:38:36 +0000
Message-ID: <34273.c361089431@nixpkgs.nixlore.dev>
In-Reply-To: <34273@nixpkgs.nixlore.dev>
References: <34273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34273#issuecomment-361089431
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also can just do `hostPlatform.system`, and make it unconditional.
