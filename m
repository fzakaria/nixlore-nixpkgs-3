From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openiscsi: 2.0-873 -> 2.0-877
Date: Wed, 21 Nov 2018 11:57:21 +0000
Message-ID: <50873.rc235358677@nixpkgs.nixlore.dev>
In-Reply-To: <50873.patch.6ce3525cf0ba@nixpkgs.nixlore.dev>
References: <50873@nixpkgs.nixlore.dev> <50873.patch.6ce3525cf0ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50873#discussion_r235358677
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/open-iscsi/default.nix b/pkgs/os-specific/linux/open-iscsi/default.nix
> @@ -29,8 +29,8 @@ stdenv.mkDerivation rec {
>    meta = with stdenv.lib; {
>      description = "A high performance, transport independent, multi-platform implementation of RFC3720";
>      license = licenses.gpl2Plus;

```suggestion
    license = licenses.gpl2;
```
According to the file `COPYING` it does not mention any later versions of the GPL
