From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installation of iterm2 fails with "ld: unknown option: -isysroot"
Date: Tue, 20 Mar 2018 04:07:19 +0000
Message-ID: <35412.c374467532@nixpkgs.nixlore.dev>
In-Reply-To: <35412@nixpkgs.nixlore.dev>
References: <35412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35412#issuecomment-374467532
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've looked into it and it looks like we are going to need at least 10.12 SDK for iTerm2 to compile. Trying to get that working in #37403
