From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gradle: `nix-build` failed but `nix-shell --run ` buildPhase commands success.
Date: Thu, 17 May 2018 04:36:06 +0000
Message-ID: <40423.c389741815@nixpkgs.nixlore.dev>
In-Reply-To: <40423@nixpkgs.nixlore.dev>
References: <40423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40423#issuecomment-389741815
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I try `export GRADLE_USER_HOME=$PWD` but still failed.

The error is now changed to lot of exceptions and finished with `e: Compiler terminated with internal error`.  Seem like there is problem with local gradle daemon connection.

[full log](https://github.com/NixOS/nixpkgs/files/2011618/log.txt)
