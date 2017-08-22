From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: support on Darwin
Date: Tue, 22 Aug 2017 22:42:47 +0000
Message-ID: <8849.c324172029@nixpkgs.nixlore.dev>
In-Reply-To: <8849@nixpkgs.nixlore.dev>
References: <8849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8849#issuecomment-324172029
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried via:
```
brew install wine
wine64 ~/Downloads/Notepad2_4.2.25_x64.exe
wine64 ~/.wine/drive_c/Program\ Files/Notepad2/Notepad2.exe
```
And it seems to run just fine:
![asdf](https://user-images.githubusercontent.com/3287933/29590758-b47e20e6-879b-11e7-8e1e-ae1682a5f3f8.png)
