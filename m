From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wire-desktop: Only blank window shown
Date: Sat, 23 Feb 2019 00:29:02 +0000
Message-ID: <56224.c466594263@nixpkgs.nixlore.dev>
In-Reply-To: <56224@nixpkgs.nixlore.dev>
References: <56224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56224#issuecomment-466594263
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you using `wire-desktop` installed from unstable on `18.09`?

Things that could help me debug are the following:
1. pasting the output of running the application with `strace`
2. run `wire-desktop` with `--devtools` and inspect if there's an errors in the console
