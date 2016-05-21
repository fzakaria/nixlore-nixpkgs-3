From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx-qt5 is not working with qt55 applications
Date: Sat, 21 May 2016 08:07:41 +0000
Message-ID: <15569.c220765142@nixpkgs.nixlore.dev>
In-Reply-To: <15569@nixpkgs.nixlore.dev>
References: <15569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15569#issuecomment-220765142
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patched `fcitx-qt5` in #15584 so it get part of `qt5LibsFun` and removed the KDE 5 dependency.
