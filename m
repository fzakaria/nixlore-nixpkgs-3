From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: termite sets unknown TERM variable
Date: Fri, 29 Sep 2017 20:15:48 +0000
Message-ID: <8473.c333228108@nixpkgs.nixlore.dev>
In-Reply-To: <8473@nixpkgs.nixlore.dev>
References: <8473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8473#issuecomment-333228108
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that not installing termite as a system package means things like `sudo` will mess up, as `TERMINFO_DIRS` will change.
