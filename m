From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability Roundup 16
Date: Wed, 04 Jan 2017 16:46:12 +0000
Message-ID: <21642.c270420188@nixpkgs.nixlore.dev>
In-Reply-To: <21642@nixpkgs.nixlore.dev>
References: <21642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21642#issuecomment-270420188
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`irssi_otr`: updated. Not sure whether we have some problems with `irssi` header installation; in this case it was easier to bruteforce `-I` flags to fit the layout, but it looks like `irssi` headers expect strange relative paths to work.

MySQL also updated.

Both fixes ported to release branch.
