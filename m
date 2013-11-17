From: "sergei-mironov" <sergei-mironov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce: enable tumbler the thumbnail manager
Date: Sun, 17 Nov 2013 10:54:36 +0000
Message-ID: <1206.c28646364@nixpkgs.nixlore.dev>
In-Reply-To: <1206@nixpkgs.nixlore.dev>
References: <1206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1206#issuecomment-28646364
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I havn't seen random crashes, but I have not got any really big photo dir. I'll have a chance to check it soon on another machine.

Still there is a tricky thing about tumbler: When I compiled tumbler without libpng support it decided not to ship tumbler-xdg-cache.so and later segfaulted on accessing it (dumbass). Adding all possible dependencies fixed it.
