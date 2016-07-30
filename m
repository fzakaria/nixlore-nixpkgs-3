From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib: add fileContents function
Date: Sat, 30 Jul 2016 12:51:40 +0000
Message-ID: <17357.c236363601@nixpkgs.nixlore.dev>
In-Reply-To: <17357@nixpkgs.nixlore.dev>
References: <17357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17357#issuecomment-236363601
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should use this to extract `.version` at least :)

It would make my life easier, since a lot of times I broke nixpkgs when bumping NixOS verison and introduced a newline.
