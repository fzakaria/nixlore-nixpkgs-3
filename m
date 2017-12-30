From: "wchresta" <wchresta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steam: add wrapper testing for libGL
Date: Sat, 30 Dec 2017 23:02:14 +0000
Message-ID: <33213.c354573482@nixpkgs.nixlore.dev>
In-Reply-To: <33213@nixpkgs.nixlore.dev>
References: <33213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33213#issuecomment-354573482
X-GitHub-Login: wchresta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe my build/test-environment was somehow tainted; I don't understand it either. I will dig into it tomorrow and try to get a proper and clean build.

As for the heredoc:
```
if [ x ]; then
  if [ y ]; then
    echo <<EOF >&2
This is ugly
And breaks indentation.
EOF
  fi
fi
```
I'm not reall happy with this.
```
