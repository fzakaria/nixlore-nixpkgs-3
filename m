From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: urlview not working on OSX
Date: Wed, 24 Jan 2018 05:45:00 +0000
Message-ID: <34210.c360027390@nixpkgs.nixlore.dev>
In-Reply-To: <34210@nixpkgs.nixlore.dev>
References: <34210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34210#issuecomment-360027390
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing you can do while this is broken is create a ```~/.urlview``` file with:

```
COMMAND open %s
```
