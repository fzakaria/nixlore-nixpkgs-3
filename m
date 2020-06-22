From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xdg-desktop-portal: 1.6.0 -> 1.7.2
Date: Mon, 22 Jun 2020 11:34:55 +0000
Message-ID: <88598.c647460661@nixpkgs.nixlore.dev>
In-Reply-To: <88598@nixpkgs.nixlore.dev>
References: <88598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88598#issuecomment-647460661
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli I believe hedning means that they are likely API/ABI compatible and there's no reason to hold up this update to also update to latest flatpak at the same time. It's also rather tedious to update flatpak in nixpkgs, the previous one had lots of fallout.
