From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: shotwell: Segmentation fault on current master
Date: Sat, 05 Oct 2019 10:42:18 +0000
Message-ID: <70435.c538638664@nixpkgs.nixlore.dev>
In-Reply-To: <70435@nixpkgs.nixlore.dev>
References: <70435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70435#issuecomment-538638664
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We upgraded vala so that might have something to do with it.
Looking over https://gitlab.gnome.org/GNOME/shotwell/commits/master, there's many crash fixes.
Though I am surprised it even succeeds to compile :smile:
