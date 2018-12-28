From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Switch default linux package to the new LTS, 4.19
Date: Fri, 28 Dec 2018 19:56:55 +0000
Message-ID: <52863.c450418098@nixpkgs.nixlore.dev>
In-Reply-To: <52863@nixpkgs.nixlore.dev>
References: <52863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52863#issuecomment-450418098
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Given that [this eval](https://hydra.nixos.org/build/86408336) includes the commit you bisected to, this seems weird.  (Look at the changes link, first commit listed.)~~

EDIT:

Hmm, hydra re-writing history is annoying me (if I understand this right).

 * https://hydra.nixos.org/build/86460857 is a cached failure.
 * Following it to https://hydra.nixos.org/build/86449641 shows a success.

EDIT2: strike-through the initial sentence, see later comment.
