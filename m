From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xournalpp: init at 1.0.8
Date: Tue, 05 Mar 2019 07:45:59 +0000
Message-ID: <56748.rc262378139@nixpkgs.nixlore.dev>
In-Reply-To: <56748.rc262042023@nixpkgs.nixlore.dev>
References: <56748@nixpkgs.nixlore.dev> <56748.rc262042023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56748#discussion_r262378139
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23086,6 +23086,8 @@ in
>  
>    xosview2 = callPackage ../tools/X11/xosview2 { };
>  
> +  xournalpp = callPackage ../applications/editors/xournalpp { };

Ah, yeah, that's a good idea - moved the `xournalpp` underneath `xournal`, and put it in the same subdirectory.
