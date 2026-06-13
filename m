From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linuxcnc: module init
Date: Sat, 13 Jun 2026 23:10:19 +0000
Message-ID: <513364.rc3408736096@nixpkgs.nixlore.dev>
In-Reply-To: <513364.rc3408665508@nixpkgs.nixlore.dev>
References: <513364@nixpkgs.nixlore.dev> <513364.rc3408665508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513364#discussion_r3408736096
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260613231019.aKR9uByCBHz-a0AFyefUN2HNk4enHHg0wYBCFsS4Eb0@z>

> diff --git a/pkgs/by-name/li/linuxcnc/package.nix b/pkgs/by-name/li/linuxcnc/package.nix
> @@ -0,0 +1,414 @@
> [...]
> +  enableParalellBuilding = true;
> +  pname = "linuxcnc";
> +  version = "2.9.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "LinuxCNC";
> +    repo = "linuxcnc";
> +    rev = "v${finalAttrs.version}";

Adjusted accordingly
