From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] New: yeganesh, a small wrapper around dmenu.
Date: Mon, 01 Apr 2013 11:19:41 +0000
Message-ID: <434.c15712214@nixpkgs.nixlore.dev>
In-Reply-To: <434@nixpkgs.nixlore.dev>
References: <434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434#issuecomment-15712214
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The code itself doesn't depend imenu. It's meant to be used like:

```
dmenu | yeganesh -x
```
