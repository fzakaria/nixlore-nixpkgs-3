From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Glib-alike packages with lib/pkgname/include/pkgnameconfig.h are splitted the wrong way
Date: Thu, 14 Apr 2016 00:56:32 +0000
Message-ID: <14673.c209704125@nixpkgs.nixlore.dev>
In-Reply-To: <14673@nixpkgs.nixlore.dev>
References: <14673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14673#issuecomment-209704125
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Phew, it seems I was wrong (about prevalence of this issue) -- there are some packages which do this but I've found only `dbus`, `gtk2` and `glib` which are both splitted and have include files in `/lib`.
