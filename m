From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE wallet crashes on start (plasma5)
Date: Thu, 13 Feb 2020 10:25:48 +0000
Message-ID: <77290.c585656465@nixpkgs.nixlore.dev>
In-Reply-To: <77290@nixpkgs.nixlore.dev>
References: <77290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77290#issuecomment-585656465
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might have something to do with this update: https://cgit.kde.org/kwalletmanager.git/commit/?id=00dfdbecf60609d5a2a354d8cfadf152dc43b8d4

https://kde.org/announcements/kde-frameworks-5.56.0.php

That changelog lists this:

```
KAuth

    Tell people they should mostly be using KF5::AuthCore
    Compile our own helper against AuthCore and not Auth
    Introduce KF5AuthCore
```
