From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 55: mupdf-1.14.0: 1 advisory
Date: Mon, 17 Dec 2018 20:01:33 +0000
Message-ID: <51740.c447979150@nixpkgs.nixlore.dev>
In-Reply-To: <51740@nixpkgs.nixlore.dev>
References: <51740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51740#issuecomment-447979150
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream bug: https://bugs.ghostscript.com/show_bug.cgi?id=700043
Fixed here: http://git.ghostscript.com/?p=mupdf.git;a=commit;h=164ddc22ee0d5b63a81d5148f44c37dd132a9356

Commit does not cherry pick cleanly. Release requested at above bug.
