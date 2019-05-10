From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: add libappindicator-gtk3 to rpath
Date: Fri, 10 May 2019 16:09:18 +0000
Message-ID: <61218.c491343594@nixpkgs.nixlore.dev>
In-Reply-To: <61218@nixpkgs.nixlore.dev>
References: <61218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61218#issuecomment-491343594
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It makes it so that slack can supply a appindicator/status-notifier-item tray icon. This will only happen when  

* the user has running in the background enabled
* XDG_CURRENT_DESKTOP='Unity' is set

otherwise, behavior is unaffected.
