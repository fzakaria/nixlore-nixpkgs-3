From: "n8cn" <n8cn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cool-retro-term fails to run
Date: Sat, 01 May 2021 13:33:53 +0000
Message-ID: <12027.c830633926@nixpkgs.nixlore.dev>
In-Reply-To: <12027@nixpkgs.nixlore.dev>
References: <12027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12027#issuecomment-830633926
X-GitHub-Login: n8cn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > In any case, I confirm this failure on nixpkgs master:
> > ```
> > QQmlApplicationEngine failed to load component
> > qrc:/main.qml:24 module "QtGraphicalEffects" is not installed
> > 
> > Cannot load QML interface
> > ```
> 
> QML packages rely on `propagatedUserEnvPkgs` so they cannot be used without being installed to a profile.

I have the same problem. how to fix?
user@ubuntu-64b-00:~$ cool-retro-term
QQmlApplicationEngine failed to load component
qrc:/main.qml:137 Type TerminalContainer unavailable
qrc:/TerminalContainer.qml:23 Type PreprocessedTerminal unavailable
qrc:/PreprocessedTerminal.qml:24 module "QMLTermWidget" is not installed

Cannot load QML interface
jre@ubuntu-64b-00:~$
