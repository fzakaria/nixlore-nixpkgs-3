From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: elevate privileges when necessary
Date: Wed, 22 Mar 2023 18:49:57 +0000
Message-ID: <57333.c1480092529@nixpkgs.nixlore.dev>
In-Reply-To: <57333@nixpkgs.nixlore.dev>
References: <57333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57333#issuecomment-1480092529
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw. an other argument to do something about privilege handling with nixos-rebuild is that [`--use-remote-sudo` seems to be broken](https://github.com/NixOS/nixpkgs/issues/118655), currently.
