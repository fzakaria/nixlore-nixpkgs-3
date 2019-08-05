From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/printers: declarative configuration
Date: Mon, 05 Aug 2019 21:19:08 +0000
Message-ID: <55510.c518404487@nixpkgs.nixlore.dev>
In-Reply-To: <55510@nixpkgs.nixlore.dev>
References: <55510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55510#issuecomment-518404487
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Damn, time for 19.09 already… But rebased, resolved conflicts, adressed more change requests. :)

@etu Thanks for your offer! :+1:  In addition to doing another round of proofreading and testing with the new changes (and old ones like the waitUntilSucceeds changes which vanished somehow but are now recreated),
could you please take a look at my expanded description for https://github.com/NixOS/nixpkgs/pull/55510#discussion_r287607053 , and try to reproduce https://github.com/NixOS/nixpkgs/pull/55510#discussion_r287606970 ?
Also, if you know Perl better than I do, could you try to get rid of that `Machine::retry` thing I don't understand like [suggested here](https://github.com/NixOS/nixpkgs/pull/55510#discussion_r255358099)? That would help alot, thank you!
