From: "Yoquec" <Yoquec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] way-secure: init at 0.2.1
Date: Sat, 26 Dec 2026 23:52:22 +0000
Message-ID: <605708.rc5063540106@nixpkgs.nixlore.dev>
In-Reply-To: <605708.patch.ea79cbdfbe6e@nixpkgs.nixlore.dev>
References: <605708@nixpkgs.nixlore.dev> <605708.patch.ea79cbdfbe6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605708#discussion_r5063540106
X-GitHub-Login: Yoquec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226235222.b30Clr_Xwev1CORLjOLQhWzykYt93N7u5Hzj-CRug2A@z>

> diff --git a/pkgs/by-name/wa/way-secure/package.nix b/pkgs/by-name/wa/way-secure/package.nix

[suggestion](https://conventionalcomments.org/): why not add the `updateScript` under `passtrhu` to get automatic updates (i.e. like in https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/pi/pimsync/package.nix#L56)?
