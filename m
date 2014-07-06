From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] watchman: new package
Date: Sun, 06 Jul 2014 20:39:49 +0000
Message-ID: <3190.c48126384@nixpkgs.nixlore.dev>
In-Reply-To: <3190@nixpkgs.nixlore.dev>
References: <3190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3190#issuecomment-48126384
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wmertens, are you thinking of `systemd.path` (http://www.freedesktop.org/software/systemd/man/systemd.path.html)? I'm not that familiar with either of these (so maybe I shouldn't say anything!), but their use-case seems a bit different. systemd is for services (although they can be one-off, short-running, whatever-services too), while watchman is a generic file monitor which can trigger actions when files change.

I haven't studied how "imperatively" systemd can be used in NixOS, but watchman seems very easy to run "quick-and-dirty". See quickstart here: https://facebook.github.io/watchman/.

@cstrahan, what do you say?
