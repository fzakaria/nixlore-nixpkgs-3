From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: update desktop items
Date: Sun, 27 Jan 2019 18:53:05 +0000
Message-ID: <54703.rc251250010@nixpkgs.nixlore.dev>
In-Reply-To: <54703.rc251245054@nixpkgs.nixlore.dev>
References: <54703@nixpkgs.nixlore.dev> <54703.rc251245054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54703#discussion_r251250010
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/default.nix b/pkgs/applications/editors/vscode/default.nix
> @@ -45,12 +47,40 @@ in
>  
>      desktopItem = makeDesktopItem {

I thought of that, but I'd have to replace a lot of things
https://github.com/Microsoft/vscode/blob/9301aefe0f5b8c2505421ee57721e5bcfde2e117/resources/linux/code.desktop#L2
