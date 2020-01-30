From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mopidy-mpris: init at 3.0.1 mopidy-somafm: init at 2.0.0 mopidy-youtube: 2.0.2 -> 3.0 mopidy-gmusic: 3.0.0 -> 4.0.0
Date: Thu, 30 Jan 2020 06:09:52 +0000
Message-ID: <78361.c580098797@nixpkgs.nixlore.dev>
In-Reply-To: <78361@nixpkgs.nixlore.dev>
References: <78361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78361#issuecomment-580098797
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unfortunately, you cannot have different versions of the same package in `python-modules`, you could try bumping that which is still compatibly with v2.0.

The other option would be to disable the other packages, however, I don't like the idea of adding packages that are already broken.
