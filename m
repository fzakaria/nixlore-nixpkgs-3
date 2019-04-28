From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Changelog meta entry
Date: Sun, 28 Apr 2019 16:39:03 +0000
Message-ID: <60371.rc279202157@nixpkgs.nixlore.dev>
In-Reply-To: <60371.patch.4f72cbe2da71@nixpkgs.nixlore.dev>
References: <60371@nixpkgs.nixlore.dev> <60371.patch.4f72cbe2da71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60371#discussion_r279202157
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hello/default.nix b/pkgs/applications/misc/hello/default.nix
> @@ -18,6 +18,7 @@ stdenv.mkDerivation rec {
>        It is fully customizable.
>      '';
>      homepage = https://www.gnu.org/software/hello/manual/;
> +    changelog = "http://git.savannah.gnu.org/cgit/hello.git/tree/NEWS?h=v${version}";

```suggestion
    changelog = "https://git.savannah.gnu.org/cgit/hello.git/plain/NEWS?h=v${version}";
```
