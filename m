From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: refactor
Date: Thu, 02 May 2019 04:37:24 +0000
Message-ID: <60664.rc280287333@nixpkgs.nixlore.dev>
In-Reply-To: <60664.patch.a1f6aacba022@nixpkgs.nixlore.dev>
References: <60664@nixpkgs.nixlore.dev> <60664.patch.a1f6aacba022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60664#discussion_r280287333
X-GitHub-Login: Mic92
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

I'd say either implement this right away or do not check in this stubbed test for now.
