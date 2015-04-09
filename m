From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add crosstool-ng package
Date: Thu, 09 Apr 2015 05:55:47 +0000
Message-ID: <6952.c91122809@nixpkgs.nixlore.dev>
In-Reply-To: <6952@nixpkgs.nixlore.dev>
References: <6952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6952#issuecomment-91122809
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's weird. I'd expect ncurses to be found if you have pkg-config in path and $PKG_CONFIG_PATH includes $ncurses/lib/pkgconfig.
