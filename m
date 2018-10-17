From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coturn: 4.5.0.7 -> 4.5.0.8
Date: Wed, 17 Oct 2018 16:19:14 +0000
Message-ID: <48525.c430694013@nixpkgs.nixlore.dev>
In-Reply-To: <48525@nixpkgs.nixlore.dev>
References: <48525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48525#issuecomment-430694013
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We've seen the  CLOCK_REALTIME error on MacOS  before, e.g. in #40084. @lnl7 do we have a fix or workaround in the meantime? If not I'd suggest to mark this package as broken on darwin.
