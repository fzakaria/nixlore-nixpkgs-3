From: "grantwwu" <grantwwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix #27757: Make Deluge only available under Python 2
Date: Wed, 09 Aug 2017 03:58:56 +0000
Message-ID: <27972.c321146200@nixpkgs.nixlore.dev>
In-Reply-To: <27972@nixpkgs.nixlore.dev>
References: <27972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27972#issuecomment-321146200
X-GitHub-Login: grantwwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rvl I see this line in the deluge wrapper script:

`export XDG_DATA_DIRS=/nix/store/2m8kkbxnch1k96vynzbpp2xnyvn3rz8c-gnome-themes-standard-3.22.1/share:/nix/store/3ypbiijmzl0v18r2bwzd7hqas8ysvxz9-adwaita-icon-theme-3.22.0/share:/nix/store/0psiqbs7h7sbc0w4d00wfx7wl4g155ab-hicolor-icon-theme-0.15/share:/nix/store/0qgr63dvaiihy25hf2lzwssqkvhv09by-cups-2.2.2/share${XDG_DATA_DIRS:+:}$XDG_DATA_DIRS
`
