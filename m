From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nomacs: build using Qt mkDerivation (+ translations)
Date: Sat, 31 Aug 2019 10:58:03 +0000
Message-ID: <67767.c526821267@nixpkgs.nixlore.dev>
In-Reply-To: <67767@nixpkgs.nixlore.dev>
References: <67767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67767#issuecomment-526821267
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should remove `wrapGAppsHook` then.

Done

> Though I'm seeing it adding `gsettings-desktop-schemas` though I don't see any bindings to gsettings.

You're right, there are no schemas provided, so it should be safe to remove `gsettings-desktop-schemas`.

Building and running works fine without it.
