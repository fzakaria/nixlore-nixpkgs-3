From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: add headers output
Date: Tue, 13 Mar 2018 17:53:35 +0000
Message-ID: <36910.rc174227285@nixpkgs.nixlore.dev>
In-Reply-To: <36910.patch.2abfbcbfc612@nixpkgs.nixlore.dev>
References: <36910@nixpkgs.nixlore.dev> <36910.patch.2abfbcbfc612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36910#discussion_r174227285
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
> @@ -87,6 +94,9 @@ in
>  
>        # install the missing headers for node-gyp
>        cp -r ${concatStringsSep " " copyLibHeaders} $out/include/node

actually they are already here in $out
