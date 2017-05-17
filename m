From: "apeschar" <apeschar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elasticsearch: add 5.x package, service
Date: Wed, 17 May 2017 13:21:28 +0000
Message-ID: <25857.c302088041@nixpkgs.nixlore.dev>
In-Reply-To: <25857@nixpkgs.nixlore.dev>
References: <25857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25857#issuecomment-302088041
X-GitHub-Login: apeschar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess so:

* ES 2.4 is still very popular.
* Due to backwards incompatibilities some packages (such as Graylog2) won't work with ES 5.x.

I don't know anything about ES 1.x. Maybe drop it, if there's no dependencies?

Does @offlinehacker have an opinion on this?
