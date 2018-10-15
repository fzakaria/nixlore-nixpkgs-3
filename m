From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Dwarf Fortress refactors
Date: Mon, 15 Oct 2018 20:00:56 +0000
Message-ID: <43085.rc225297396@nixpkgs.nixlore.dev>
In-Reply-To: <43085.rc225281109@nixpkgs.nixlore.dev>
References: <43085@nixpkgs.nixlore.dev> <43085.rc225281109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43085#discussion_r225297396
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dwarf-fortress/game.json b/pkgs/games/dwarf-fortress/game.json
> @@ -0,0 +1,86 @@
> +{

We can probably delete some... Last 1-2 are usually compatible with all of the tools. Sometimes people play on older ones because new versions break save files.
