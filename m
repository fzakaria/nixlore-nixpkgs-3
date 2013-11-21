From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: Update to 2.1.0
Date: Thu, 21 Nov 2013 15:57:19 +0000
Message-ID: <1261.c28996068@nixpkgs.nixlore.dev>
In-Reply-To: <1261@nixpkgs.nixlore.dev>
References: <1261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1261#issuecomment-28996068
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure this includes all necessary dependencies (e.g. python for `fish-configure`)? Last time I tried it, it was missing much stuff, but still worked most of the time because it was in the environment.

Try running fish with `PATH=` to see if it still finds all necessary things
