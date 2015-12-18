From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Improve and standardize input methods
Date: Fri, 18 Dec 2015 23:07:33 +0000
Message-ID: <11254.c165917267@nixpkgs.nixlore.dev>
In-Reply-To: <11254@nixpkgs.nixlore.dev>
References: <11254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11254#issuecomment-165917267
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel Thanks, I tried to update [pyqt](http://nixpaste.lbr.uno/JfMPcRpr) to use Qt 5.5 and the input method worked fine.
Just by curiosity, is there any special reason to have `qt5` defaulting to `qt54` while `qt5Libs` is defaulting to `qt55`?
