From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freedesktop modules: disable by default
Date: Tue, 13 Aug 2019 16:04:39 +0000
Message-ID: <45920.c520899083@nixpkgs.nixlore.dev>
In-Reply-To: <45920@nixpkgs.nixlore.dev>
References: <45920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45920#issuecomment-520899083
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's mostly because it's not quite there yet to being able to be used by everyone, and it brings in rather large dependencies.

Sure, but:
- It's an important DE component - things will behave weirdly without it e.g. file chooser dialogs.
- We decided we could live without it so long as the DE/xserver modules set it.

It's true that it's probably less annoying to unexpectedly have `portal` disabled than e.g. `mime`, though.
