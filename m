From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] mesa: 19.2.1 -> 19.2.3 (and associated fixes)
Date: Sun, 10 Nov 2019 12:55:35 +0000
Message-ID: <72999.c552192215@nixpkgs.nixlore.dev>
In-Reply-To: <72999@nixpkgs.nixlore.dev>
References: <72999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72999#issuecomment-552192215
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed a patch to fix the `qtbase` build on Darwin and bumped the default version of Qt from 5.11 to 5.12 on Darwin.

This is required as Qt 5.11 no longer builds, and I'd rather spend my time fixing Qt 5.12 than going down the rabbit hole of patching old unsupported software.
