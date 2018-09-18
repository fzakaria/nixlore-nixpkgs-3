From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: 2.0.52 -> 2.1.4
Date: Tue, 18 Sep 2018 07:31:37 +0000
Message-ID: <46599.rc218324809@nixpkgs.nixlore.dev>
In-Reply-To: <46599.rc218323906@nixpkgs.nixlore.dev>
References: <46599@nixpkgs.nixlore.dev> <46599.rc218323906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46599#discussion_r218324809
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/fix-paths.patch b/pkgs/games/anki/fix-paths.patch
> @@ -1,99 +1,105 @@
> [...]
> +@@ -12,16 +12,7 @@ import threading
> +
> + # locate web folder in source/binary distribution
> + def _getExportFolder():
> +-    # running from source?
> +-    srcFolder = os.path.join(os.path.dirname(__file__), "..")
> +-    webInSrcFolder = os.path.abspath(os.path.join(srcFolder, "web"))
> +-    if os.path.exists(webInSrcFolder):

I think not... I can't really remember because I did this at least a couple of weeks ago
