From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [18.09] Keybase updates
Date: Sun, 10 Feb 2019 21:53:03 +0000
Message-ID: <55429.c462177973@nixpkgs.nixlore.dev>
In-Reply-To: <55429@nixpkgs.nixlore.dev>
References: <55429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55429#issuecomment-462177973
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, realized that it's obviously a problem with `autoPatchelfHook` and backporting all the changes to it fixes this and another backport pr that uses it.

Not sure if that could cause problems for stable, but I'd like to care for `18.09` as best I can until the next release.
