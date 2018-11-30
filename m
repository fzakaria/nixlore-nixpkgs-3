From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reptyr: enable on 32-bit ARM Linux and x86 FreeBSD
Date: Fri, 30 Nov 2018 14:38:39 +0000
Message-ID: <51259.rc237880959@nixpkgs.nixlore.dev>
In-Reply-To: <51259.patch.57f3c6d39ae0@nixpkgs.nixlore.dev>
References: <51259@nixpkgs.nixlore.dev> <51259.patch.57f3c6d39ae0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51259#discussion_r237880959
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/reptyr/default.nix b/pkgs/os-specific/linux/reptyr/default.nix
> @@ -20,9 +20,14 @@ stdenv.mkDerivation rec {
>  
>    makeFlags = ["PREFIX=$(out)"];
>    meta = {

Also add `meta.homepage`
