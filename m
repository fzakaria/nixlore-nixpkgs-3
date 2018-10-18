From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Thu, 18 Oct 2018 22:19:55 +0000
Message-ID: <48637.rc226484069@nixpkgs.nixlore.dev>
In-Reply-To: <48637@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r226484069
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/elementary/switchboard-plugs/security-privacy/hardcode-location-gsettings.patch b/pkgs/desktops/elementary/switchboard-plugs/security-privacy/hardcode-location-gsettings.patch
> @@ -0,0 +1,34 @@
> [...]
> +index a1de86a..8fd8cd3 100644
> +--- a/src/Views/LocationPanel.vala
> ++++ b/src/Views/LocationPanel.vala
> +@@ -1,7 +1,7 @@
> + // -*- Mode: vala; indent-tabs-mode: nil; tab-width: 4 -*-
> + /*-
> +  * Copyright (c) 2017-2018 elementary LLC. (https://elementary.io)
> +- * Copyright (C) 2017 David Hewitt <davidmhewitt@gmail.com>

Could you drop the whitespace change hunks? Possibly clean it up upstream.
