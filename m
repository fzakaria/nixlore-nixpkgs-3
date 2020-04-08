From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kwallet-pam: just provide plugin path for qtbase
Date: Wed, 08 Apr 2020 10:43:29 +0000
Message-ID: <84689.c610885866@nixpkgs.nixlore.dev>
In-Reply-To: <84689@nixpkgs.nixlore.dev>
References: <84689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84689#issuecomment-610885866
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So for now, just get a QT_PLUGIN_PATH value for qtbase, providing the
> xcb plugin which is the one we need. XDG_DATA_DIRS appears to be
> unnecessary.

Let's also add `qtwayland`, otherwise I expect it will break for our Wayland users.
