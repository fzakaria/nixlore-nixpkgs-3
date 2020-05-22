From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-appservice-slack: 1.2.0 -> 1.3.1
Date: Fri, 22 May 2020 21:05:36 +0000
Message-ID: <87665.c632908591@nixpkgs.nixlore.dev>
In-Reply-To: <87665@nixpkgs.nixlore.dev>
References: <87665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87665#issuecomment-632908591
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have to change the current working directory to `${pkg}/lib/node_modules/matrix-appservice-slack` before running `matrix-appservice-slack` or am I missing something?

Yes, pretty much. I have a service configuration for it that looks like this:
https://gist.github.com/kampka/a3d05fde767aabea612a040129ffa259
