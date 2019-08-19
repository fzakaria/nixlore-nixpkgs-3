From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE Plasma widget installer needs GPG
Date: Mon, 19 Aug 2019 16:04:15 +0000
Message-ID: <10979.c522643611@nixpkgs.nixlore.dev>
In-Reply-To: <10979@nixpkgs.nixlore.dev>
References: <10979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10979#issuecomment-522643611
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to add `gnupg` to `PATH` for `plasma-workspace`. It's a quick fix, but I haven't had time to work on it.
