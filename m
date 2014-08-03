From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot run a headless X: Xvfb cannot find xkbcomp
Date: Sun, 03 Aug 2014 14:45:47 +0000
Message-ID: <3441.c50992288@nixpkgs.nixlore.dev>
In-Reply-To: <3441@nixpkgs.nixlore.dev>
References: <3441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3441#issuecomment-50992288
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fact that we need a wrapper for Xvfb is troublesome. xpra doesn't work because of it (because it doesn't know about the wrapper, which is a non-standard thing).
