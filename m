From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-history: Add tests
Date: Fri, 13 Dec 2019 22:51:41 +0000
Message-ID: <75625.c565638877@nixpkgs.nixlore.dev>
In-Reply-To: <75625@nixpkgs.nixlore.dev>
References: <75625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75625#issuecomment-565638877
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace Sorry for the noise, I can't reopen the old PR for some reason.

This changes ships without the module and a refactored test so that it at least provides a usage example for how to (potentially) use the package.

It feels like there is a `meta` field missing for those kind of things though. 
`meta.longDescription` seem like more of a general description filed than a field containing literal examples. Do you have any advice on where that kind of documentation should go?
