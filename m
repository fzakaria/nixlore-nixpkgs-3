From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] [WIP] oslo-config: 4.13.2 -> 5.1.0
Date: Wed, 13 Dec 2017 16:21:16 +0000
Message-ID: <32602.c351442026@nixpkgs.nixlore.dev>
In-Reply-To: <32602@nixpkgs.nixlore.dev>
References: <32602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32602#issuecomment-351442026
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thing is, that the update resulted in more dependencies which resulted in new errors (and more update) and more dependencies. a never ending cycle.

Regarding the overlay, i think only a single python version would be enough to provide the functionality of openstack. This however would not solve the issue if people would actually want to use certain libraries in their project.

imho each module should come with a huge warning sign if it pulls dependencies from openstack ...
