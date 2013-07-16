From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] weston now compiles ! but I could not run it
Date: Tue, 16 Jul 2013 00:29:21 +0000
Message-ID: <649.c21013843@nixpkgs.nixlore.dev>
In-Reply-To: <649@nixpkgs.nixlore.dev>
References: <649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/649#issuecomment-21013843
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, I can start weston (not weston-launch) inside my KDE session (don't remember if I tried this before):

$ ./result/bin/weston

That opens up a weston compositor window with a minimal "desktop". It has a terminal icon in the upper left corner (clicking it starts a terminal) and textual clock in the upper right corner.
