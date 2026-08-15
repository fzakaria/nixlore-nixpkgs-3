From: "ProxyVT" <ProxyVT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qmplay2: 26.06.27 -> 26.12.21
Date: Sat, 15 Aug 2026 19:46:28 +0000
Message-ID: <548515.rc3790124127@nixpkgs.nixlore.dev>
In-Reply-To: <548515.rc3789705703@nixpkgs.nixlore.dev>
References: <548515@nixpkgs.nixlore.dev> <548515.rc3789705703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548515#discussion_r3790124127
X-GitHub-Login: ProxyVT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260815194628.ma-KjOkBdBnRQzf7ZkzjFQUIxa7RjcFhZUlKY5Jjbr4@z>

> diff --git a/pkgs/by-name/qm/qmplay2/sources.nix b/pkgs/by-name/qm/qmplay2/sources.nix
> @@ -21,13 +21,13 @@
>      let
>        self = {
>          pname = "vulkan-headers";

I checked this two vulkan-headers versions (1.4.350 / 1.4.358), and there are no major breaking API changes that would affect player (mostly just new extensions and minor spec updates). Since it compiles and runs fine, it's okay to stick with the latest one.
