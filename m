From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxqt-config-monitor is not working
Date: Mon, 23 Sep 2019 18:46:28 +0000
Message-ID: <69315.c534232222@nixpkgs.nixlore.dev>
In-Reply-To: <69315@nixpkgs.nixlore.dev>
References: <69315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69315#issuecomment-534232222
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the service `kscreen` which it tries to activate isn't wrapped.
