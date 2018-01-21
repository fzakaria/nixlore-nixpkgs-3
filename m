From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flameshot: init at 0.5.0
Date: Sun, 21 Jan 2018 17:44:40 +0000
Message-ID: <34096.r90339103@nixpkgs.nixlore.dev>
In-Reply-To: <34096@nixpkgs.nixlore.dev>
References: <34096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34096#pullrequestreview-90339103
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
                       ^~~~~~~~~~
src/utils/screengrabber.cpp:51:10: note: implicit use of 'this' pointer is only allowed within the evaluation of a call to a 'constexpr' member function
src/utils/screengrabber.cpp:38:8: error: case value is not a constant expression
                case m_info.GNOME: {
                     ^~~~~~~~~~~~
src/utils/screengrabber.cpp:38:8: note: implicit use of 'this' pointer is only allowed within the evaluation of a call to a 'constexpr' member function
2 errors generated.
make: *** [Makefile:2074: screengrabber.o] Error 1
builder for '/nix/store/jlahkn045lp2p0mf2zr0r3hdkrkagnwy-flameshot-0.5.0.drv' failed with exit code 2
error: build of '/nix/store/jlahkn045lp2p0mf2zr0r3hdkrkagnwy-flameshot-0.5.0.drv' failed
```
