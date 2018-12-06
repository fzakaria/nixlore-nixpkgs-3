From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tecoc: add BSD and Darwin/OSX support
Date: Thu, 06 Dec 2018 12:00:48 +0000
Message-ID: <51598.c444848561@nixpkgs.nixlore.dev>
In-Reply-To: <51598@nixpkgs.nixlore.dev>
References: <51598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51598#issuecomment-444848561
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It very loosely resembles the meaning of the Apache license. However, from what I can see, I would consider it a non-standard license. A simple way to go about it would be to just give the link:
```
license = {  url = https://github.com/blakemcbride/TECOC/tree/master/doc; };
```
