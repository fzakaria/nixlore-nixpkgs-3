From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Sage on nixos
Date: Wed, 09 May 2018 23:20:28 +0000
Message-ID: <39981.c387903672@nixpkgs.nixlore.dev>
In-Reply-To: <39981@nixpkgs.nixlore.dev>
References: <39981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39981#issuecomment-387903672
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh  I've moved flask-oldsessions, flask-openid and python-openid under the sage scope.

Status update:

I have removed all unnecessary dependencies and made lots of minor improvements. I'm
currently polishing patches and upstreaming them when possible and appropriate.

I'll also have to figure out how `makeScope` and `newScope` work because I think I
should use those in `default.nix`.

Other than that all the dependencies except the python patches have been merged. Also
sage 8.2 final was released.
