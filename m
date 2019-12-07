From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: 1.3.0 -> 1.3.2
Date: Sat, 07 Dec 2019 07:32:51 +0000
Message-ID: <75137.rc355106407@nixpkgs.nixlore.dev>
In-Reply-To: <75137.patch.1435cc33679d@nixpkgs.nixlore.dev>
References: <75137@nixpkgs.nixlore.dev> <75137.patch.1435cc33679d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75137#discussion_r355106407
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/syncthing/add-stcli-target.patch b/pkgs/applications/networking/syncthing/add-stcli-target.patch
> @@ -1,17 +1,17 @@
> [...]
>   	},
> -+	"stcli": {
> -+		name:        "stcli",
> -+		description: "Syncthing CLI",
> -+		buildPkg:    "github.com/syncthing/syncthing/cmd/stcli",
> -+		binaryName:  "stcli", // .exe will be added automatically for Windows builds
> -+	},
> ++    "stcli": {

Bit of a nitpick, but: the Go standard for indentation is to use literal tab characters, and your editor appears to have replaced these with spaces. Could you update this to use tabs?
