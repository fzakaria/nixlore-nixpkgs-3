From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idea: move meta to each package
Date: Sun, 02 Sep 2018 15:20:31 +0000
Message-ID: <45948.c417938125@nixpkgs.nixlore.dev>
In-Reply-To: <45948@nixpkgs.nixlore.dev>
References: <45948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45948#issuecomment-417938125
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is because Nix internally uses builtins.unsafeGetAttrPos "description" package.meta to find the file a package is from.

I wonder if you'd get better results simpler by tweaking this logic. Maybe `src` would be a better attribute?
