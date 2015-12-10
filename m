From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rkt: add service
Date: Thu, 10 Dec 2015 01:27:03 +0000
Message-ID: <11565.c163457320@nixpkgs.nixlore.dev>
In-Reply-To: <11565@nixpkgs.nixlore.dev>
References: <11565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11565#issuecomment-163457320
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Automatic gc sounds like a good idea, I've added it. Not sure about socket activation though, it's already failing for me with Docker (#11478). I think that can always be added at a later point.
