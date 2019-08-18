From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/55] emacs-packages: Drop deprecated package sets
Date: Sun, 18 Aug 2019 16:11:13 +0000
Message-ID: <66301.c522334599@nixpkgs.nixlore.dev>
In-Reply-To: <66301@nixpkgs.nixlore.dev>
References: <66301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66301#issuecomment-522334599
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, leaving garbage in the tree until some later PR seems counterproductive to me.

OK fair enough, I've dropped all old packages in this PR.

I'm still on the fence about aliases, I don't think that the bisect use case is a good enough reason.
I'd like others to chime in with an opinion on this too.

I aim to merge this before the 19.09 release.
