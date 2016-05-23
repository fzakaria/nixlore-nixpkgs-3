From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE5 starting slow on unstable
Date: Mon, 23 May 2016 07:33:28 +0000
Message-ID: <15632.c220907021@nixpkgs.nixlore.dev>
In-Reply-To: <15632@nixpkgs.nixlore.dev>
References: <15632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15632#issuecomment-220907021
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be a deadlocking issue with `kded` in combination with Qt 5.6.
https://bugs.kde.org/show_bug.cgi?id=359611
https://bugs.kde.org/show_bug.cgi?id=361568
I read in one of these issues as well as somewhere else that patches for Qt 5.6 are available to solve that. I guess we'll see a release of Qt 5.6.1 soon.
