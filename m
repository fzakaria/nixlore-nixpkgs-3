From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awsebcli: 3.12.2 -> 3.12.3
Date: Thu, 22 Feb 2018 07:43:05 +0000
Message-ID: <35315.rc169874942@nixpkgs.nixlore.dev>
In-Reply-To: <35315.patch.e5a64bd1f129@nixpkgs.nixlore.dev>
References: <35315@nixpkgs.nixlore.dev> <35315.patch.e5a64bd1f129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35315#discussion_r169874942
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/awsebcli/default.nix b/pkgs/tools/virtualization/awsebcli/default.nix
> @@ -67,11 +67,11 @@ let
>  in with localPython.pkgs; buildPythonApplication rec {
>    name = "${pname}-${version}";

Please get rid of the `name`, it isn't needed anymore.
