From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] universal-ctags: 2017-09-22 -> 2018-01-05
Date: Fri, 05 Jan 2018 09:48:35 +0000
Message-ID: <33447.rc159839841@nixpkgs.nixlore.dev>
In-Reply-To: <33447.rc159839075@nixpkgs.nixlore.dev>
References: <33447@nixpkgs.nixlore.dev> <33447.rc159839075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33447#discussion_r159839841
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/universal-ctags/default.nix b/pkgs/development/tools/misc/universal-ctags/default.nix
> @@ -2,22 +2,25 @@

What are the benefits ? if it's to export the data in some format, I would say let it be. The interface doesn't seem too stable yet. I guess if a popular editor relied on it, it could make sense (I wouldn't call geany popular but I believe it might use this)
