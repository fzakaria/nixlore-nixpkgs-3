From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: 4.1.3 -> 4.2.1
Date: Fri, 02 Nov 2018 03:28:05 +0000
Message-ID: <49605.c435260114@nixpkgs.nixlore.dev>
In-Reply-To: <49605@nixpkgs.nixlore.dev>
References: <49605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49605#issuecomment-435260114
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, thanks!

Tried with a few example projects, seems to work as expected!

I don't think it's a big deal re:tests, but on the other hand 'find' hopefully isn't too hard to make available.
Looks like it is available already so I suppose it'll need some build system fixups (hardcoded paths probably)?

Well if you want to look into it feel free but I'm good with this as-is.
