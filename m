From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] deepin.startdde: init at 5.0.1
Date: Wed, 08 Jan 2020 01:18:49 +0000
Message-ID: <63813.c571847964@nixpkgs.nixlore.dev>
In-Reply-To: <63813@nixpkgs.nixlore.dev>
References: <63813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63813#issuecomment-571847964
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've moved the modules into https://github.com/NixOS/nixpkgs/pull/77293 so we can integrate this and get one small step closer. Will merge after eval succeeds.

Here's the diff of what was dropped from this PR
* https://gist.github.com/worldofpeace/723e197421073b046a5a0dd6c9b7bffb

and I had to rewrite two commits into https://github.com/NixOS/nixpkgs/pull/77293 so anything here didn't touch the modules.
