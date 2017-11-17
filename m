From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ckb: currently broken due to recent Qt5 changes
Date: Fri, 17 Nov 2017 04:13:44 +0000
Message-ID: <30519.c345140754@nixpkgs.nixlore.dev>
In-Reply-To: <30519@nixpkgs.nixlore.dev>
References: <30519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30519#issuecomment-345140754
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Likely there is a way to make `~/.nix-profile/lib/qt-5.9` disappear even when Qt is installed into the user env, but this may and likely will break Qt applications installed into the user env (unless system and user versions of Qt are exactly the same). Let's continue in #30551.
