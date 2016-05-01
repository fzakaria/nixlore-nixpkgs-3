From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Java segfaults when running JOSM
Date: Sun, 01 May 2016 16:35:04 +0000
Message-ID: <15117.c216054077@nixpkgs.nixlore.dev>
In-Reply-To: <15117@nixpkgs.nixlore.dev>
References: <15117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15117#issuecomment-216054077
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like that stacktrace is fairly common: https://bugzilla.redhat.com/show_bug.cgi?id=988896

Just google for crashes in `gray_find_cell` and you'll find several stack traces that look almost identical to this one, minus the JVM stuff.
