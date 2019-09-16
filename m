From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimageTools: add at-spi2-core to multiPkgs
Date: Mon, 16 Sep 2019 14:21:25 +0000
Message-ID: <68873.c531799658@nixpkgs.nixlore.dev>
In-Reply-To: <68873@nixpkgs.nixlore.dev>
References: <68873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68873#issuecomment-531799658
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh From previous discussions I've seen on this exact situation appearing upstream didn't really have a "taste" for it. Perhaps they don't declare `at-spi2-core` because `at-spi2-atk` depends on it so it gets pulled in on impure environments.
