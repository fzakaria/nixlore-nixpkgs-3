From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: power management is not loaded in plasma 5
Date: Thu, 09 Aug 2018 18:41:46 +0000
Message-ID: <24563.c411856844@nixpkgs.nixlore.dev>
In-Reply-To: <24563@nixpkgs.nixlore.dev>
References: <24563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24563#issuecomment-411856844
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a look for the place where the 'Session' field from `$HOME/.config/ksmserverrc` is saved. This is done by code from `plasma-desktop`.

https://lxr.kde.org/search?_string=ksmserverrc

From there I do not understand how the `[Session: saved at previous logout]` entry is written.
