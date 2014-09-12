From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add MuseScore 1.3.
Date: Fri, 12 Sep 2014 13:11:30 +0000
Message-ID: <4049.c55400668@nixpkgs.nixlore.dev>
In-Reply-To: <4049@nixpkgs.nixlore.dev>
References: <4049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4049#issuecomment-55400668
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cillianderoiste  please try
  env -i DISPLAY=$DISPLAY QT_PLUGIN_PATH=$HOME/.nix-profile/lib/qt4/plugins $HOME/.nix-profile/bin/mscore
