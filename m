From: "demin-dmitriy" <demin-dmitriy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slock: added documentation to nixpkgs manual
Date: Thu, 23 Feb 2017 17:00:28 +0000
Message-ID: <23112.c282053291@nixpkgs.nixlore.dev>
In-Reply-To: <23112@nixpkgs.nixlore.dev>
References: <23112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23112#issuecomment-282053291
X-GitHub-Login: demin-dmitriy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Want just to note, that I have in my configuration just
```
wrappers = {
    slock.source = "${pkgs.slock}/bin/slock";
};
```
I'm not sure, what is "the right way" though.
