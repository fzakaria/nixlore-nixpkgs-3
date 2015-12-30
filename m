From: "kragniz" <kragniz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cool-retro-term fails to run
Date: Wed, 30 Dec 2015 15:56:58 +0000
Message-ID: <12027.c168023570@nixpkgs.nixlore.dev>
In-Reply-To: <12027@nixpkgs.nixlore.dev>
References: <12027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12027#issuecomment-168023570
X-GitHub-Login: kragniz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I've been looking into this a bit and added `qtquickcontrols` and `qtgraphicaleffects` to buildInputs. The error message is now:

```
$ cool-retro-term 
QQmlApplicationEngine failed to load component
qrc:/main.qml:116 Type TerminalContainer unavailable
qrc:/TerminalContainer.qml:37 Type PreprocessedTerminal unavailable
qrc:/PreprocessedTerminal.qml:24 module "QMLTermWidget" is not installed
```
