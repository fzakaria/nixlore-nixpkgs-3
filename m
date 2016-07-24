From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildPhase is not available in nix-shell for buildPythonPackage
Date: Sun, 24 Jul 2016 07:59:47 +0000
Message-ID: <11069.c234763740@nixpkgs.nixlore.dev>
In-Reply-To: <11069@nixpkgs.nixlore.dev>
References: <11069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11069#issuecomment-234763740
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess this is a general thing that also happens outside of `pythonPackages`. It’s more of a documentation issue, otherwise stdenv would have to be patched. Hrm.
