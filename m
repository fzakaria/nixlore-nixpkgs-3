From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-tools: Fix build
Date: Sat, 29 Sep 2018 13:09:47 +0000
Message-ID: <47520.c425644149@nixpkgs.nixlore.dev>
In-Reply-To: <47520@nixpkgs.nixlore.dev>
References: <47520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47520#issuecomment-425644149
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wireguard build is not really broken as you can see here: https://hydra.nixos.org/build/81868965
as it also accept a list of list. However your solution is better
