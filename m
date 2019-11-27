From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpdris2: use python3 for #74295
Date: Wed, 27 Nov 2019 23:37:56 +0000
Message-ID: <74373.c559286419@nixpkgs.nixlore.dev>
In-Reply-To: <74373@nixpkgs.nixlore.dev>
References: <74373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74373#issuecomment-559286419
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pjones That's because this uses the libnotify library and glib through gobject-introspection.
See my review https://github.com/NixOS/nixpkgs/pull/74373#pullrequestreview-323962392 with exact instructions.
