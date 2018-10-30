From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gxplugins-lv2: init at 0.5
Date: Tue, 30 Oct 2018 05:13:36 +0000
Message-ID: <48847.rc229177946@nixpkgs.nixlore.dev>
In-Reply-To: <48847.rc229139028@nixpkgs.nixlore.dev>
References: <48847@nixpkgs.nixlore.dev> <48847.rc229139028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48847#discussion_r229177946
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17103,6 +17103,8 @@ with pkgs;
>  
>    gxmessage = callPackage ../applications/misc/gxmessage { };
>  
> +  gxplugins.lv2 = callPackage ../applications/audio/gxplugins.lv2 { };

Thanks for the feedback.
I'm happy to make this change, but I'd like to understand your comment.

>ofborg says zero builds

Where does it say that?

Should I also rename:
- sisco.lv2 
- eteroj.lv2 
- ir.lv2
?
