From: "mdaiter" <mdaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riak: adding Darwin support
Date: Wed, 22 Mar 2017 10:48:16 +0000
Message-ID: <24163.rc107382229@nixpkgs.nixlore.dev>
In-Reply-To: <24163.rc107245700@nixpkgs.nixlore.dev>
References: <24163@nixpkgs.nixlore.dev> <24163.rc107245700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24163#discussion_r107382229
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/riak/2.2.0.nix b/pkgs/servers/nosql/riak/2.2.0.nix
> @@ -30,7 +31,7 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [
>      which unzip erlang pam

Should be resolved now
