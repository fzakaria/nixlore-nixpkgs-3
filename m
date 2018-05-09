From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pgrep and pkill segfault when no pattern is given
Date: Wed, 09 May 2018 08:25:08 +0000
Message-ID: <40208.c387662356@nixpkgs.nixlore.dev>
In-Reply-To: <40208@nixpkgs.nixlore.dev>
References: <40208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40208#issuecomment-387662356
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's this issue: https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=894917

Should be fixed in 54c6a9c7104660757a713a8d2795df57b59251c5 & currently on staging.
