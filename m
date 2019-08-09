From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] deepin.startdde: init at 5.0.1
Date: Fri, 09 Aug 2019 12:24:30 +0000
Message-ID: <63813.c519898679@nixpkgs.nixlore.dev>
In-Reply-To: <63813@nixpkgs.nixlore.dev>
References: <63813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63813#issuecomment-519898679
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that I need to adjust the wrapping of these things more, and the addition of `wrapQtAppsHook` has added an interesting theming issue. We probably need to re-add a library to `systemPackages`.

I have stuff locally for the wrappers though.
