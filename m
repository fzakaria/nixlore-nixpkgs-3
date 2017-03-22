From: "xvapx" <xvapx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pyqt5 built with qt5.8 can't find or load the plugin xcb
Date: Wed, 22 Mar 2017 10:40:57 +0000
Message-ID: <24189.c288360218@nixpkgs.nixlore.dev>
In-Reply-To: <24189@nixpkgs.nixlore.dev>
References: <24189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24189#issuecomment-288360218
X-GitHub-Login: xvapx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Solved, I upgraded and rebooted, now `/run/current-system` does contain qt5.8 libs and there is no error.
