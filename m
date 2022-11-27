From: "theAkito" <theAkito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemctl --user is broken
Date: Sun, 27 Nov 2022 04:53:18 +0000
Message-ID: <15653.c1328171434@nixpkgs.nixlore.dev>
In-Reply-To: <15653@nixpkgs.nixlore.dev>
References: <15653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15653#issuecomment-1328171434
X-GitHub-Login: theAkito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> XDG_RUNTIME_DIR="/run/user/$UID" systemctl --user

Works for me on `22.05.4334.0faaf0a9bb6 (Quokka)`.

I changed almost nothing about the installed operating system, except adding some users. That's it.

So, definitely not some random user-setup specific issue.
