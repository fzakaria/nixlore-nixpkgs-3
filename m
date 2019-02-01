From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs coredumps after update
Date: Fri, 01 Feb 2019 18:21:48 +0000
Message-ID: <23160.c459818591@nixpkgs.nixlore.dev>
In-Reply-To: <23160@nixpkgs.nixlore.dev>
References: <23160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23160#issuecomment-459818591
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am now running most recent emacs from unstable over my x2go connection as is with no issues. I think the issue was the older emacs somehow called gtk3 in a way that requested some X11 extensions that x2go does not support (GLX, etc.). Calibre mentioned above may be have been having the same problem.
