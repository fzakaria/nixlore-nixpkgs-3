From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] initial vdr plugin xineliboutput-2.1.0
Date: Sun, 16 Jun 2019 12:50:22 +0000
Message-ID: <63113.rc294082653@nixpkgs.nixlore.dev>
In-Reply-To: <63113.rc293744921@nixpkgs.nixlore.dev>
References: <63113@nixpkgs.nixlore.dev> <63113.rc293744921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63113#discussion_r294082653
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/vdr/plugins.nix b/pkgs/applications/video/vdr/plugins.nix
> @@ -11,6 +12,8 @@ let
>    };
>  in {
>  
> +  xineliboutput = callPackage ./xineliboutput {};

I am on board with breaking up huge files. In this case it would be straight forward to give every plugin it's own file?
