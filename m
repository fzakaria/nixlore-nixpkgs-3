From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CMake complains with "sh: ps: command not found" in Nix on darwin
Date: Mon, 07 Jul 2014 15:01:02 +0000
Message-ID: <2561.c48190077@nixpkgs.nixlore.dev>
In-Reply-To: <2561@nixpkgs.nixlore.dev>
References: <2561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2561#issuecomment-48190077
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there no way to hard-code the path of `${coreutils}/bin/ps` into CMake?
