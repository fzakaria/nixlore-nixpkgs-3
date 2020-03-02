From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] python: add pythonRemoveTestsDirHook
Date: Mon, 02 Mar 2020 18:43:04 +0000
Message-ID: <81538.c593554549@nixpkgs.nixlore.dev>
In-Reply-To: <81538@nixpkgs.nixlore.dev>
References: <81538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81538#issuecomment-593554549
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that we're talking about hooks, I started off a hook that would remove requirements from a wheel https://github.com/NixOS/nixpkgs/compare/master...FRidh:python-deps-hook, that way it should work regardless of where the dependency is listed. It's not functioning (need to look further into zipfile class) but it shows the idea.
