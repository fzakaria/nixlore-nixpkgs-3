From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: allow iwd as Wi-Fi backend
Date: Mon, 16 Sep 2019 15:12:21 +0000
Message-ID: <68147.c531822223@nixpkgs.nixlore.dev>
In-Reply-To: <68147@nixpkgs.nixlore.dev>
References: <68147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68147#issuecomment-531822223
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would have been no-op until https://github.com/NixOS/nixpkgs/commit/b4044a3f2a56b95e76e8091a8e5d9c52fa24a3b6 landed. We could revert it on master to fix the issue, as the assertion for that was broken. And then we can revert my fixup commit and merge.
Though I'm short on time with other things currently.
