From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: don't refer to deprecated option aliases
Date: Fri, 18 Oct 2019 21:10:29 +0000
Message-ID: <71338.r304139271@nixpkgs.nixlore.dev>
In-Reply-To: <71338@nixpkgs.nixlore.dev>
References: <71338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71338#pullrequestreview-304139271
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Example is fine
![Screenshot from 2019-10-18 17-08-55](https://user-images.githubusercontent.com/28888242/67128554-03be4600-f1ca-11e9-90ef-22bfdcdda6b7.png)

Though what implications does this have on users upgrading nix versions?
(when was gc-keep-outputs == keep-outputs a compatible config?)

Reviewed-by: worldofpeace <worldofpeace@users.noreply.github.com>
