From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces-scripted: fix a container networking bug
Date: Mon, 24 Sep 2018 10:44:30 +0000
Message-ID: <47252.c423935599@nixpkgs.nixlore.dev>
In-Reply-To: <47252@nixpkgs.nixlore.dev>
References: <47252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47252#issuecomment-423935599
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, containers test was failing for one year :)

I admit I don't see the full picture of networking dependencies and what should trigger a restart given changed configuration, but exclusion of bridges does sound like a step forward.
