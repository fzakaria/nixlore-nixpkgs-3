From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Keybase updates
Date: Fri, 08 Feb 2019 02:13:50 +0000
Message-ID: <55428.c461666919@nixpkgs.nixlore.dev>
In-Reply-To: <55428@nixpkgs.nixlore.dev>
References: <55428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55428#issuecomment-461666919
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing that `keybase-gui` has `gnome2.GConf` as build input.

I'd like to figure out if that is needed, as I'd like to remove that dependency wherever possible.
