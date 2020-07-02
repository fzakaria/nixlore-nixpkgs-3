From: "zeratax" <zeratax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mirage: init at 0.5.1
Date: Thu, 02 Jul 2020 19:27:19 +0000
Message-ID: <84150.c653183237@nixpkgs.nixlore.dev>
In-Reply-To: <84150@nixpkgs.nixlore.dev>
References: <84150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84150#issuecomment-653183237
X-GitHub-Login: zeratax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah right thanks @jonringer that's kinda what I thought. and libmediainfo is installed by pymediainfo.

And pyfastcopy is apparently only interesting for python versions < 3.8
https://github.com/mirukana/mirage/blob/87d34082deb1db3c8f784876cd4aa7202471b8db/src/backend/media_cache.py#L25
