From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: nixos-generate-config: document all the common things
Date: Wed, 25 Apr 2018 07:27:43 +0000
Message-ID: <36274.c384187118@nixpkgs.nixlore.dev>
In-Reply-To: <36274@nixpkgs.nixlore.dev>
References: <36274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36274#issuecomment-384187118
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated.

Most frequently changing things are now gone to the configuration.nix(5). I left some of the DE setup in because xfce and slim are the most stable pieces of DE software ever, they are not going to change frequently (unlike Gnome and KDE). If you want to remove those lines I suggest we remove all DE setup then starting with KDE, since it's the most frequently changing thing in this config.

Unfree examples use "hello-unfree" package and so they are very un-corporate now.

I think I answered to all other nitpicks, feel free to reiterate if you disagree with the current state of the file.
