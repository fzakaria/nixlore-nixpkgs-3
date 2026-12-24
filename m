From: "assembledev" <assembledev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] programs.opencode: init
Date: Thu, 24 Dec 2026 17:06:22 +0000
Message-ID: <602935.rc5048540400@nixpkgs.nixlore.dev>
In-Reply-To: <602935.patch.dc49db0e6a41@nixpkgs.nixlore.dev>
References: <602935@nixpkgs.nixlore.dev> <602935.patch.dc49db0e6a41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602935#discussion_r5048540400
X-GitHub-Login: assembledev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
> @@ -24,8 +24,12 @@
>  
>  - [RPCS3](https://rpcs3.net), a PlayStation 3 emulator and debugger. Available as [programs.rpcs3](#opt-programs.rpcs3.enable). It also raises the hard `memlock` limit so RPCS3 can lock the 2 GiB it requests on startup.
>  
> +

Inconsistent with neighboring lines
