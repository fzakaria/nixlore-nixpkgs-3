From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos boot doc: document boot.debug1devices
Date: Mon, 01 Jun 2020 10:04:54 +0000
Message-ID: <73350.c636756086@nixpkgs.nixlore.dev>
In-Reply-To: <73350@nixpkgs.nixlore.dev>
References: <73350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73350#issuecomment-636756086
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe `boot.debug1mounts` should be documented as well? It's the same thing but it `fail`s after `neededForBoot` file systems are mounted.
