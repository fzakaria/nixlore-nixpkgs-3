From: "alekcz" <alekcz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pixie: refactor to allow macOS build
Date: Wed, 17 Jan 2018 21:49:33 +0000
Message-ID: <33771.c358459021@nixpkgs.nixlore.dev>
In-Reply-To: <33771@nixpkgs.nixlore.dev>
References: <33771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33771#issuecomment-358459021
X-GitHub-Login: alekcz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bendlas on pixie 0.1 yes. But with support i686 is being phased out in general, we'd be digging a hole. Also things like libuv and pypy will get harder and harder to support on i686.

https://www.archlinux.org/news/the-end-of-i686-support/
