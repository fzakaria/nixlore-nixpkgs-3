From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goimapnotify: init at 2.0
Date: Wed, 15 Apr 2020 18:28:37 +0000
Message-ID: <83385.r394018779@nixpkgs.nixlore.dev>
In-Reply-To: <83385@nixpkgs.nixlore.dev>
References: <83385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83385#pullrequestreview-394018779
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Besides the comment I left, it seems to build and run but I don't get any output when I run:

```
./result-bin/bin/goimapnotify -conf ~/.config/goimapnotify.conf -list
```

No idea why's that. Also, the project seems somewhat unmaintained, at least for 5 months or so:

https://gitlab.com/shackra/goimapnotify/-/issues/4 && https://gitlab.com/shackra/goimapnotify/activity
