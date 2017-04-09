From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.mysqlBackup don't work with default settings
Date: Sun, 09 Apr 2017 15:14:27 +0000
Message-ID: <24728.c292791955@nixpkgs.nixlore.dev>
In-Reply-To: <24728@nixpkgs.nixlore.dev>
References: <24728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24728#issuecomment-292791955
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works now after my change yesterday.

@Mic92 that are some nice to have features, thanks!

>systemd won't send you an email

i like to get notified when something goes wrong.

So to resolve this issue:

1. the module needs to get rewritten with systemd timers
2. it should work out of the box (or tell how mysql permissions need to be set)
