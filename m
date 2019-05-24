From: "Jomik" <Jomik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: Allow passing packages to add to PATH
Date: Fri, 24 May 2019 11:18:43 +0000
Message-ID: <61999.c495580650@nixpkgs.nixlore.dev>
In-Reply-To: <61999@nixpkgs.nixlore.dev>
References: <61999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61999#issuecomment-495580650
X-GitHub-Login: Jomik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe we should (also/instead) add a `makeWrapperArgs` parameter?

That seems like a good idea, tbh, since this expression is a _wrapper_, it makes sense that you can add more args to it. 👍
