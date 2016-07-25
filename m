From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] travis-ci improvements
Date: Mon, 25 Jul 2016 16:07:44 +0000
Message-ID: <13006.c234999952@nixpkgs.nixlore.dev>
In-Reply-To: <13006@nixpkgs.nixlore.dev>
References: <13006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13006#issuecomment-234999952
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do we want to achieve?

We could pipe the build into a small script that tags stdout and stderr differently, and then if the build failed show all errors together with the last 500 stdout lines. That same script could output a dot every 100 lines.

Do we want build output for successful builds?
