From: "xvapx" <xvapx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox fails to start due to Qt being unable to load "xcb" platform plugin
Date: Sat, 25 Mar 2017 12:34:38 +0000
Message-ID: <24315.c289209075@nixpkgs.nixlore.dev>
In-Reply-To: <24315@nixpkgs.nixlore.dev>
References: <24315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24315#issuecomment-289209075
X-GitHub-Login: xvapx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be useful to set QT_DEBUG_PLUGINS to 1 and run the command again.
