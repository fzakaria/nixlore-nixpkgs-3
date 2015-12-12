From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nm-openvpn uid conflicts with uid standard normal user
Date: Sat, 12 Dec 2015 13:38:31 +0000
Message-ID: <11317.c164151112@nixpkgs.nixlore.dev>
In-Reply-To: <11317@nixpkgs.nixlore.dev>
References: <11317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11317#issuecomment-164151112
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't at least `isSystemUser = true` be set? I think we should fix this issue for now and create a new one to investigate the collision.
