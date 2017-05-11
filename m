From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/stdenv: how to mkDerivation with no srcs
Date: Thu, 11 May 2017 05:01:19 +0000
Message-ID: <23971.c300682806@nixpkgs.nixlore.dev>
In-Reply-To: <23971@nixpkgs.nixlore.dev>
References: <23971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23971#issuecomment-300682806
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mkDerivation without unpack phase is still useful because of its fixup phase: https://github.com/nixos-users/wiki/wiki/General-recommendations#package-simple-custom-scripts
