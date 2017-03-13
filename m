From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unclutter-xfixes.service: wantedBy default.target:
Date: Mon, 13 Mar 2017 21:29:10 +0000
Message-ID: <23841.c286249717@nixpkgs.nixlore.dev>
In-Reply-To: <23841@nixpkgs.nixlore.dev>
References: <23841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23841#issuecomment-286249717
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Until graphical-session, it seems to me the only sane solution is to do `systemctl --user start` as part of `sessionCommands` (or similar mechanisms).
