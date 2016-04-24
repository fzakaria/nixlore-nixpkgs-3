From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why does Qt 5 setup hook add all Qt modules to propagated user env packages?
Date: Sun, 24 Apr 2016 13:39:46 +0000
Message-ID: <14937.c213956598@nixpkgs.nixlore.dev>
In-Reply-To: <14937@nixpkgs.nixlore.dev>
References: <14937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14937#issuecomment-213956598
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think [this line](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/qt-5/5.4/qtbase/setup-hook.sh#L31) in Qt 5 setup hook produces this. Still testing what happens without it. I'm not sure why is this needed; cc @ttuegel 

EDIT: commenting this line fixes my problem
