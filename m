From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Removing qt{4,5}SDK
Date: Thu, 20 Aug 2015 14:20:44 +0000
Message-ID: <9342.c133027590@nixpkgs.nixlore.dev>
In-Reply-To: <9342@nixpkgs.nixlore.dev>
References: <9342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9342#issuecomment-133027590
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, if you look at qtXSDK code, you'll find, that there is no big difference between Qt Creator and Qt SDK (only in name and in propagated build inputs).

That can be a very big difference if the Qt Creator build remembers the location of `qmake`. Have you tried to use the Qt SDK without configuration before and after your changes?
