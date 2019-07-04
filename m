From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-music-scripts: fix build
Date: Thu, 04 Jul 2019 01:52:01 +0000
Message-ID: <64221.c508308908@nixpkgs.nixlore.dev>
In-Reply-To: <64221@nixpkgs.nixlore.dev>
References: <64221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64221#issuecomment-508308908
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah that sounds impure.

Also you need to drop the `pytest-mock` commit because it's also been fixed on master
* https://github.com/NixOS/nixpkgs/commit/5923cdd539c2363954e21613403a86fced62e3dc
