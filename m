From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: support package=mysql57
Date: Mon, 19 Nov 2018 19:48:36 +0000
Message-ID: <49735.c440019487@nixpkgs.nixlore.dev>
In-Reply-To: <49735@nixpkgs.nixlore.dev>
References: <49735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49735#issuecomment-440019487
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was thinking less along the lines of randomized password and more along the lines of an `initialHashedPassword` option. But yes, socket-based auth is also good. And yes, I suppose we can merge this, since it restores the old behaviour, in the meantime.
