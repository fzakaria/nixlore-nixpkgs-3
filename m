From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Patchwork
Date: Sat, 10 Mar 2018 18:44:32 +0000
Message-ID: <35334.c372054290@nixpkgs.nixlore.dev>
In-Reply-To: <35334@nixpkgs.nixlore.dev>
References: <35334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35334#issuecomment-372054290
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ... That yarn.lock file is huge (4k+ lines). Can it be fetched instead or something (without causing IFD problems)?

Sounds like "without causing IFD problems" is indeed not possible, yes? Still 4K is heavy, not sure how important this is to everyone.  It certainly would be a problem if we had many such files...
