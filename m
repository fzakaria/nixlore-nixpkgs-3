From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [18.03] firefox updates (59.0 -> 59.0.1, firefox-esr: 52.7.1esr -> 52.7.2esr)
Date: Sun, 18 Mar 2018 21:08:38 +0000
Message-ID: <37309.c374047314@nixpkgs.nixlore.dev>
In-Reply-To: <37309@nixpkgs.nixlore.dev>
References: <37309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37309#issuecomment-374047314
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record: On ARM we also need to add this patch https://hg.mozilla.org/releases/mozilla-esr52/rev/5cd5586a2f48 to fix the libvorbis/tremor issue.

I'll include that in this PR.
