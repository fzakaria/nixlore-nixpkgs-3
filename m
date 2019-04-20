From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brillo: init at 1.4.8
Date: Sat, 20 Apr 2019 13:22:27 +0000
Message-ID: <58173.c485118366@nixpkgs.nixlore.dev>
In-Reply-To: <58173@nixpkgs.nixlore.dev>
References: <58173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58173#issuecomment-485118366
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like you might want to nudge upstream on that 1.4.6 release...
```
~> brillo -V
brillo 1.4.5
```

https://gitlab.com/cameronnemo/brillo/blob/v1.4.6/src/light.h#L8

The issue persists. I have to assume I'm doing something wrong at this point. As a KDE user I don't actually need this program... so I'm going to leave it up to someone else to say whether the program works or not. It would be nice if at least one person other than @alexarice could confirm this works under X11 as expected.
