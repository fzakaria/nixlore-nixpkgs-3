From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to reset password from Spotify app
Date: Fri, 03 May 2019 08:06:16 +0000
Message-ID: <60306.c488996845@nixpkgs.nixlore.dev>
In-Reply-To: <60306@nixpkgs.nixlore.dev>
References: <60306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60306#issuecomment-488996845
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is some bug with spotify for linux that makes some buttons inaccessible by mouse. The dropdown menu that gives access to settings is affected by this. That might also cause this issue, although I haven't tested it.

One workaround is to instead navigate by keyboard: Highlight the button using the arrow keys, then press enter. There is already an issue somewhere that mentions the workaround, but I can't find it right now.
