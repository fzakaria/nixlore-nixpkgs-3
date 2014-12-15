From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Create service abstraction layer (proposal, prototype)
Date: Mon, 15 Dec 2014 00:30:39 +0000
Message-ID: <5246.c66937598@nixpkgs.nixlore.dev>
In-Reply-To: <5246@nixpkgs.nixlore.dev>
References: <5246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5246#issuecomment-66937598
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman 

> My idea of multi instances is to have multiple instances of the service :P Instead of e.g. one nginx httpd, you can define multiple nginx httpd using different versions for example. E.g. pgsql 9.3 and pgsql 9.4.

I would like to work on that when we solve this is done in some way.

> About systemd services, those should be more automatized starting from the sal services. Otherwise it becomes annoying to write services.

Yes, but user managment, this is not part of sal services. Sal has to provide required deffinitions for security, so systemd will be able to define users. And yes in that case i should also add service dependencies in sal, but that's not such a big problem i guess.
