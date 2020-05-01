From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE/Plasma: support spellchecking / dictionaries
Date: Fri, 01 May 2020 10:50:33 +0000
Message-ID: <26654.c622342000@nixpkgs.nixlore.dev>
In-Reply-To: <26654@nixpkgs.nixlore.dev>
References: <26654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26654#issuecomment-622342000
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this still a problem? @ttuegel 

It seems that hunspell paths are not hardcoded in hunspelldict.h anymore: https://cgit.kde.org/sonnet.git/tree/src/plugins/hunspell/hunspelldict.h

But they are still hardcoded in https://cgit.kde.org/sonnet.git/tree/src/plugins/hunspell/hunspellclient.cpp#n45
