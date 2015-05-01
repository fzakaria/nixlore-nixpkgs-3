From: "seagreen" <seagreen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slim uses "Session: xterm" instead of "Session: none + xmonad"
Date: Fri, 01 May 2015 15:39:33 +0000
Message-ID: <4300.c98160254@nixpkgs.nixlore.dev>
In-Reply-To: <4300@nixpkgs.nixlore.dev>
References: <4300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4300#issuecomment-98160254
X-GitHub-Login: seagreen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also having this issue. Strangely, I can work around it by intentionally failing my first login attempt. "Session: none + xmonad" then shows up correctly and things work from there.
