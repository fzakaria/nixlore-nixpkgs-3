From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: terminator terminal application breaks $PATH in nix
Date: Sat, 23 Mar 2019 19:23:46 +0000
Message-ID: <47290.c475897404@nixpkgs.nixlore.dev>
In-Reply-To: <47290@nixpkgs.nixlore.dev>
References: <47290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47290#issuecomment-475897404
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I guess with new buildPythonPackage it just doesn't run? And there is double wrapping, indeed…
