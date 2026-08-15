From: "ProxyVT" <ProxyVT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qmplay2: 26.06.27 -> 26.08.02
Date: Sat, 15 Aug 2026 19:27:47 +0000
Message-ID: <548515.rc3790089932@nixpkgs.nixlore.dev>
In-Reply-To: <548515.rc3789705703@nixpkgs.nixlore.dev>
References: <548515@nixpkgs.nixlore.dev> <548515.rc3789705703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548515#discussion_r3790089932
X-GitHub-Login: ProxyVT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260815192747.QHaQGgIw-VDakj0bFRvnAYhGz9NLmC5a8HAnjcOeoJo@z>

> diff --git a/pkgs/by-name/qm/qmplay2/sources.nix b/pkgs/by-name/qm/qmplay2/sources.nix
> @@ -21,13 +21,13 @@
>      let
>        self = {
>          pname = "vulkan-headers";

> Why are we not using the global vulkan headers package?

At some point QmVk library failed to build against upstream vulkan-headers, so I pinned it to the version used by QMPlay2 repo.
