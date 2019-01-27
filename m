From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: update desktop items
Date: Sun, 27 Jan 2019 16:49:42 +0000
Message-ID: <54703.rc251245054@nixpkgs.nixlore.dev>
In-Reply-To: <54703.patch.a516c49ee7c2@nixpkgs.nixlore.dev>
References: <54703@nixpkgs.nixlore.dev> <54703.patch.a516c49ee7c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54703#discussion_r251245054
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/default.nix b/pkgs/applications/editors/vscode/default.nix
> @@ -45,12 +47,40 @@ in
>  
>      desktopItem = makeDesktopItem {

Should we just take the upstream one, and just replace the executable path?
