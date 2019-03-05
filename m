From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: patch vscode wrapper to use predetermined path
Date: Tue, 05 Mar 2019 22:35:54 +0000
Message-ID: <56885.rc262720521@nixpkgs.nixlore.dev>
In-Reply-To: <56885.patch.55aea6cf517b@nixpkgs.nixlore.dev>
References: <56885@nixpkgs.nixlore.dev> <56885.patch.55aea6cf517b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56885#discussion_r262720521
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/Absolute_VSCODE_PATH.patch b/pkgs/applications/editors/vscode/Absolute_VSCODE_PATH.patch
> @@ -0,0 +1,24 @@
> +diff --git a/resources/linux/bin/code.sh b/resources/linux/bin/code.sh

This isn't a source build, so this patch will have no effect.
