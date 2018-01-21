From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: chrome remote desktop
Date: Sun, 21 Jan 2018 09:30:43 +0000
Message-ID: <34084.c359235158@nixpkgs.nixlore.dev>
In-Reply-To: <34084@nixpkgs.nixlore.dev>
References: <34084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34084#issuecomment-359235158
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar , thanks for the reply. The chromium extension installs fine, but it requires host app installed. I've already tried to package that, but it doesn't work. [Failed attempt](https://gist.github.com/balsoft/997fae0c1b454353ca46d4a16a68ef41)
When I try to setup chromium extension, it tells me to "download and install the chrome remote desktop host" (or close to that; I'm trying to translate from russian to english), and doesn't allow me to continue.
By the way, this is only my second attempt on writing nix expressions, so if it is terrible please correct me.
