From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/munin: change activationScript to preStart script
Date: Thu, 24 Jul 2014 10:26:26 +0000
Message-ID: <3359.c49991456@nixpkgs.nixlore.dev>
In-Reply-To: <3359@nixpkgs.nixlore.dev>
References: <3359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3359#issuecomment-49991456
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have to update plugins once system is activated so that it picks up any new services (let's say you activated postgresql).
