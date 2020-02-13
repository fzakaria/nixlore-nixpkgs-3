From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.xapps: move gobject-introspection to buildInputs
Date: Thu, 13 Feb 2020 22:32:59 +0000
Message-ID: <79780.c586004759@nixpkgs.nixlore.dev>
In-Reply-To: <79780@nixpkgs.nixlore.dev>
References: <79780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79780#issuecomment-586004759
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not entirely academic – lot of people are cross-compiling stuff. Though to be fair `gobject-introspection` is currently borked for cross and `strictDeps` break setup hooks (https://github.com/NixOS/nixpkgs/issues/56943).
