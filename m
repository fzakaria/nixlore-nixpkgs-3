From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox-wrapper: rename gdkWayland->forceWayland; always use libglvnd
Date: Wed, 13 Nov 2019 22:56:22 +0000
Message-ID: <73365.c553642611@nixpkgs.nixlore.dev>
In-Reply-To: <73365@nixpkgs.nixlore.dev>
References: <73365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73365#issuecomment-553642611
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI `libglvnd` is becoming a propagated input of `libGL` https://github.com/NixOS/nixpkgs/pull/72999/files#diff-183f9a17793cc3d409a82e827a38a21dR54
