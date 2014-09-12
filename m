From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add MuseScore 1.3.
Date: Fri, 12 Sep 2014 14:29:24 +0000
Message-ID: <4049.c55410851@nixpkgs.nixlore.dev>
In-Reply-To: <4049@nixpkgs.nixlore.dev>
References: <4049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4049#issuecomment-55410851
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should it run from result/ ? Here I have this symbolic link:
$HOME/.nix-profile/lib/qt4 -> /nix/store/6w9irdab9b21wcrx88xjki0bhxjdfkk8-musescore-1.3/lib/qt4
after install and I would think that that suffices.
