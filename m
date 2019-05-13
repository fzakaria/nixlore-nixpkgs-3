From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: refactor
Date: Mon, 13 May 2019 14:00:22 +0000
Message-ID: <60664.rc283360196@nixpkgs.nixlore.dev>
In-Reply-To: <60664.rc280287333@nixpkgs.nixlore.dev>
References: <60664@nixpkgs.nixlore.dev> <60664.rc280287333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60664#discussion_r283360196
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/doc/tests/eclipse-01.nix b/pkgs/tools/security/ghidra/doc/tests/eclipse-01.nix
> @@ -0,0 +1,8 @@
> +# Expected result:
> +# An Eclipse instance should start, with the GhidraDev
> +# plugin attached as a debugger to a headless Ghidra
> +# that is built with an out-of-tree plugin. The debugger
> +# should stop in a breakpoint in the plugin source code
> +# and display the appropriate source location.
> +
> +#TODO not yet implemented

Giving up on this for the moment, possible starting points:
https://testing.bredex.de/test-machine-setup.html https://www.eclipse.org/rcptt/
I have no idea how to work any of this stuff.
