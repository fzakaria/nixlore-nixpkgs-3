From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gitlab: 12.7.6 -> 12.8.1
Date: Tue, 03 Mar 2020 18:01:32 +0000
Message-ID: <81556.rc387196234@nixpkgs.nixlore.dev>
In-Reply-To: <81556.patch.90850696e158@nixpkgs.nixlore.dev>
References: <81556@nixpkgs.nixlore.dev> <81556.patch.90850696e158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81556#discussion_r387196234
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitlab/gitaly/deps.nix b/pkgs/applications/version-management/gitlab/gitaly/deps.nix
> @@ -1319,8 +1319,8 @@
>      fetch = {
>        type = "git";
>        url = "https://github.com/ugorji/go";
> -      rev = "d75b2dcb6bc8";
> -      sha256 = "0di1k35gpq9bp958ywranpbskx2vdwlb38s22vl9rybm3wa5g3ps";
> +      rev = "v1.1.4";

I'd like to get a quick confirmation from @flokli that undoing this change from https://github.com/NixOS/nixpkgs/pull/80062 is fine.
