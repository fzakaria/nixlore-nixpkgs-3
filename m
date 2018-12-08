From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] displaylink: changed systemd start to not block
Date: Sat, 08 Dec 2018 23:57:26 +0000
Message-ID: <51760.c445499122@nixpkgs.nixlore.dev>
In-Reply-To: <51760@nixpkgs.nixlore.dev>
References: <51760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51760#issuecomment-445499122
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the first sed command inserts a line onto line 2, so don't know how I
would substitute for that. And the secound just replaces some text, so it
could easily be replaced by substitute, but not substituteAll, as the file
operating on, is downloaded from a external source (no templating
variables) :/

Have I understood correctly?

EDIT: I will look into it, and see what I can do :)
