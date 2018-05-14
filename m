From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] meguca: init at 2018-05-17
Date: Mon, 14 May 2018 15:33:08 +0000
Message-ID: <39482.c388860626@nixpkgs.nixlore.dev>
In-Reply-To: <39482@nixpkgs.nixlore.dev>
References: <39482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39482#issuecomment-388860626
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I'm afraid I tried and it didn't work like how I wanted it to.
meguca seems to rely on some very specific versions of JS and I couldn't get it to work otherwise.
However if I can lock them into certain versions, that's not so much an issue.
I also couldn't integrate them into `pkgs/development/node-packages/node-packages-v6.json` without breaking the rules, it said it has to be only command line tools or end-user packages like gulp. See [this doc](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/node.section.md).
If you have any other suggestions on what might work, or if I can integrate into `pkgs/development/node-packages/node-packages-v6.json` anyway, I'm all ears.
