From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.34
Date: Thu, 19 Sep 2019 19:16:32 +0000
Message-ID: <68608.c533270380@nixpkgs.nixlore.dev>
In-Reply-To: <68608@nixpkgs.nixlore.dev>
References: <68608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68608#issuecomment-533270380
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added gnome-initial-setup module https://github.com/NixOS/nixpkgs/pull/68608/commits/78a849b82d235e51889d847fb6af507dcbda1967.
There's an issue with it trying to start in GDM. Upstream has conflicts for this which I've manually setup in the module, but they seem to have no affect.
