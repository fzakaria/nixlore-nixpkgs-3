From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nomacs: build using Qt mkDerivation (+ translations)
Date: Fri, 30 Aug 2019 15:50:58 +0000
Message-ID: <67767.r282114055@nixpkgs.nixlore.dev>
In-Reply-To: <67767@nixpkgs.nixlore.dev>
References: <67767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67767#pullrequestreview-282114055
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We should remove `wrapGAppsHook` then.

Though I'm seeing it adding `gsettings-desktop-schemas` though I don't see any bindings to gsettings.
