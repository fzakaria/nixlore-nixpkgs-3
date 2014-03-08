From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i18n.consoleKeyMap: Accept string or path.
Date: Sat, 08 Mar 2014 17:02:54 +0000
Message-ID: <1767.c37102975@nixpkgs.nixlore.dev>
In-Reply-To: <1767@nixpkgs.nixlore.dev>
References: <1767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1767#issuecomment-37102975
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I guess @the-kenny meant `loadkeys`, not `loadkeymap` (because there is no such binary). And indeed it does accept a path (both with `-u` and without).
