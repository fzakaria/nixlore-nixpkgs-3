From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arandr: Stop crashing when trying to open dialog boxes
Date: Mon, 20 May 2019 12:16:45 +0000
Message-ID: <61738.c493961908@nixpkgs.nixlore.dev>
In-Reply-To: <61738@nixpkgs.nixlore.dev>
References: <61738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61738#issuecomment-493961908
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So why does `gsettings-desktop-schemas` go to `buildInputs` but `gobject-introspection` go to `nativeBuildInputs`? I checked the documentation about these variables but bounced off it.
