From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove newline in PS1
Date: Sun, 16 Feb 2020 12:57:03 +0000
Message-ID: <68599.c586703383@nixpkgs.nixlore.dev>
In-Reply-To: <68599@nixpkgs.nixlore.dev>
References: <68599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68599#issuecomment-586703383
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe you could mention it on Discourse and ask for people's opinions.
I don't really care either way, since I use fish and it does this:

```
$ echo "Foo"
Foo
$ echo -n "foo"
foo⏎                                                                                                                                                                                                                                           $
```

However when I use bash on other distros I'm sometimes confused where my PS1 indicator has gone when it's just at the end of a long line without `\n`.
So I concur with @lheckemann that I don't want my prompt messed up.

As you mentioned it has been like this for >10 years so I wouldn't change it willy nilly.
