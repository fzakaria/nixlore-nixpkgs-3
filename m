From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitolite: customize .gitolite.rc declaratively
Date: Wed, 13 Sep 2017 16:56:00 +0000
Message-ID: <29295.c329230695@nixpkgs.nixlore.dev>
In-Reply-To: <29295@nixpkgs.nixlore.dev>
References: <29295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29295#issuecomment-329230695
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool! I didn't know that it was possible to append things to .gitolite.rc like that. So far I've been maintaining mine manually.

I know very little perl. Does this method allow customizing/overriding everything in .gitolite.rc? As in, here are no drawbacks by this "append" style of manipulating the config file?

Having multiple

```
# per perl rules, this should be the last line in such a file:
1;
```

sections in the file is OK etc.?
