From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] hardening: fix #18995
Date: Wed, 07 Mar 2018 00:43:32 +0000
Message-ID: <28029.rc172708997@nixpkgs.nixlore.dev>
In-Reply-To: <28029.patch.273ce83f29a2@nixpkgs.nixlore.dev>
References: <28029@nixpkgs.nixlore.dev> <28029.patch.273ce83f29a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28029#discussion_r172708997
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -7,7 +7,6 @@ fi
>  
>  : ${outputs:=out}
>  
> -

Did you do this intentionally?
