From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-studio: repackage in an FHS environment
Date: Wed, 13 Jul 2016 13:22:53 +0000
Message-ID: <16752.c232353015@nixpkgs.nixlore.dev>
In-Reply-To: <16752@nixpkgs.nixlore.dev>
References: <16752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16752#issuecomment-232353015
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Searched the web and found that this works (Ubuntu + Nix): `_JAVA_OPTIONS='-Dawt.useSystemAAFontSettings=on -Dswing.aatext=true' android-studio`

Hm, it fixes the text on the first window, but further on in the setup wizard there are elements without text. Annoying...
