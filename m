From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ipfs improvements
Date: Mon, 28 Aug 2017 21:19:14 +0000
Message-ID: <28621.c325485199@nixpkgs.nixlore.dev>
In-Reply-To: <28621@nixpkgs.nixlore.dev>
References: <28621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28621#issuecomment-325485199
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The service is now `exec`ing `/run/wrappers/bin/fusermount` (which has the setuid root bit set), but it's still having some kind of privilege error. I'm having a real hard time figuring out what it is. Can someone have a look? I refactored as suggested.
