From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unclutter-xfixes.service: wantedBy default.target:
Date: Mon, 13 Mar 2017 14:12:33 +0000
Message-ID: <23841.c286118491@nixpkgs.nixlore.dev>
In-Reply-To: <23841@nixpkgs.nixlore.dev>
References: <23841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23841#issuecomment-286118491
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the reason graphical doesn't work is because it's not a valid user target. default implies it'll be start for all sessions which is also strictly incorrect.
