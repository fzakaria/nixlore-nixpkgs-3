From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timetable: init at 1.0.6
Date: Wed, 26 Jun 2019 19:19:30 +0000
Message-ID: <63788.rc297827425@nixpkgs.nixlore.dev>
In-Reply-To: <63788.patch.0c739fd88cf3@nixpkgs.nixlore.dev>
References: <63788@nixpkgs.nixlore.dev> <63788.patch.0c739fd88cf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63788#discussion_r297827425
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/timetable/default.nix b/pkgs/applications/office/timetable/default.nix
> @@ -0,0 +1,54 @@
> +{ stdenv
> +, fetchFromGitHub
> +, gtk3

```suggestion
, gtk3
, glib
```
