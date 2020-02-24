From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rngd: fix clean shutdown
Date: Mon, 24 Feb 2020 15:49:41 +0000
Message-ID: <80920.c590395825@nixpkgs.nixlore.dev>
In-Reply-To: <80920@nixpkgs.nixlore.dev>
References: <80920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80920#issuecomment-590395825
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think there's still something suspicious, as rngd takes quite a lot of total CPU time during system startup for me (on 20.03 beta, notebook with minimal services).

How'd you measure it exactly?
