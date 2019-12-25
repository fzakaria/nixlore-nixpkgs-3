From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sway: add programs.sway.extraOptions
Date: Wed, 25 Dec 2019 16:32:50 +0000
Message-ID: <76437.c568914320@nixpkgs.nixlore.dev>
In-Reply-To: <76437@nixpkgs.nixlore.dev>
References: <76437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76437#issuecomment-568914320
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@primeos 

Thank you much for the answer!

> I guess this is only/mainly relevant when using the session file with a login manager.

Mainly for that, right.

> It might be better to add an option like extraOptions (string or e.g. list of strings) to keep it more generic and add examples for verbose, debug, unsupported-gpu (proprietary AMD), and my-next-gpu-wont-be-nvidia (Nvidia).

Will do! Thanks for suggestion.

> If it does indeed run without proprietary drivers this could qualify for a bug report I guess (maybe one should ask very politely though, especially if the name of a certain company (it who must not be named) is mentioned, which might cause "discomfort" for some readers).

Yes, it runs on Intel card. I've created an upstream issue, but I doubt they will invest time into this https://github.com/swaywm/sway/issues/4838
