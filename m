From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pydruid: init at 0.5.8
Date: Thu, 20 Feb 2020 05:47:58 +0000
Message-ID: <80345.rc381778767@nixpkgs.nixlore.dev>
In-Reply-To: <80345.patch.615a77e3d615@nixpkgs.nixlore.dev>
References: <80345@nixpkgs.nixlore.dev> <80345.patch.615a77e3d615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80345#discussion_r381778767
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libuv/default.nix b/pkgs/development/libraries/libuv/default.nix
> @@ -19,6 +19,7 @@ stdenv.mkDerivation rec {
>        "threadpool_multiple_event_loops" # times out on slow machines
>        "get_passwd" # passed on NixOS but failed on other Linuxes
>        "tcp_writealot" # times out sometimes
> +      "ipc_closed_handle" # times out

```suggestion
```
avoid mass rebuild
