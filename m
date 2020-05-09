From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_build-bazel-package:_switch_hash_mode_to_?= =?utf-8?q?=E2=80=9Cflat=E2=80=9D?=
Date: Sat, 09 May 2020 04:40:43 +0000
Message-ID: <87314.rc422452274@nixpkgs.nixlore.dev>
In-Reply-To: <87314.patch.2a8d05627bc9@nixpkgs.nixlore.dev>
References: <87314@nixpkgs.nixlore.dev> <87314.patch.2a8d05627bc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87314#discussion_r422452274
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow-probability/default.nix b/pkgs/development/python-modules/tensorflow-probability/default.nix
> @@ -61,7 +61,7 @@ let
>      bazelTarget = ":pip_pkg";
>  
>      fetchAttrs = {
> -      sha256 = "0135nxxvkmjzpd80r1g9fdkk9h62g0xlvp32g5zgk0hkma5kq0bx";
> +      sha256 = "0000000000000000000000000000000000000000000000000000";

```suggestion
      sha256 = "0nmk7sbgl1ag20333v9r7l5cka6wapbskikfhi3y5a8l9f6hxkl3";
```
