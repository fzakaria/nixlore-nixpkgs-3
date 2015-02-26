From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddclient module: fix module
Date: Thu, 26 Feb 2015 16:56:09 +0000
Message-ID: <6448.c76216637@nixpkgs.nixlore.dev>
In-Reply-To: <6448@nixpkgs.nixlore.dev>
References: <6448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6448#issuecomment-76216637
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman: Huh? How does Type=simple (foreground) help with logging in systemd? Doesn't systemd log everything always, no matter what Type= is? Or were you talking specifically about ddclient, and that it may behave differently (logs more?) when given the -foreground flag?
