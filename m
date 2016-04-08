From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodejs default version / outdated nodejs
Date: Fri, 08 Apr 2016 08:09:34 +0000
Message-ID: <13103.c207296796@nixpkgs.nixlore.dev>
In-Reply-To: <13103@nixpkgs.nixlore.dev>
References: <13103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13103#issuecomment-207296796
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hope you don't mind me reactivating this thread but I think it's better to fit this in here instead of creating a new ticket: At the end of April nodejs 6.0 will be released which will be the the next LTS release:

![lts-schedule](https://github.com/nodejs/LTS/raw/master/schedule.png)

Starting October version 6.0 will be the most recent active LTS release. My suggestion would be:
- Introduce 6.0 as `nodejs-6_x` once it is available
- Switch `nodejs` derivation to 6.0 in October

How does that sound ? /cc @lo1tuma
