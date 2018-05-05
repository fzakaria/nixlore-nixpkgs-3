From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: add tools to output that we were building anyway
Date: Sat, 05 May 2018 23:56:15 +0000
Message-ID: <39813.c386843130@nixpkgs.nixlore.dev>
In-Reply-To: <39813@nixpkgs.nixlore.dev>
References: <39813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39813#issuecomment-386843130
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for working on this (@peterhoeg). I am currently building things and running a nox-review over night. It looks pretty cleanish. As Matthew already mentioned `substituteInPlace` would have be nicer but if that is not a working solution I am fine with the proposed one.

I'll give it some verification during the coming day. I expect no major breakage since we are just adding a few files.
