From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoPackage: remove go version from name
Date: Tue, 13 Dec 2016 11:53:47 +0000
Message-ID: <21111.c266719742@nixpkgs.nixlore.dev>
In-Reply-To: <21111@nixpkgs.nixlore.dev>
References: <21111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21111#issuecomment-266719742
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The **application** term was the only thing stopping me from making PR :/ I feel it awkward too but I couldn't find a better name.
Although the rename idea could be just because I wrongly associate `buildGoPackage` with a **Go source package** but instead it should be understand only as **Nix package built from Go source**.
