From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dovecot: no " in mailbox.name
Date: Fri, 09 Feb 2018 11:46:44 +0000
Message-ID: <34759.c364412706@nixpkgs.nixlore.dev>
In-Reply-To: <34759@nixpkgs.nixlore.dev>
References: <34759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34759#issuecomment-364412706
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did backport this to 17.09 and then realized that we can not use `strMatching` there yet. Do you have another solution? E.g. build another type

The issue is that the regex code isn't present on 17.09 per default.
