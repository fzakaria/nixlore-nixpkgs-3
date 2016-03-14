From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add jo
Date: Mon, 14 Mar 2016 11:31:21 +0000
Message-ID: <13834.c196269662@nixpkgs.nixlore.dev>
In-Reply-To: <13834@nixpkgs.nixlore.dev>
References: <13834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13834#issuecomment-196269662
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have never tried to convince people to adopt the update-walker across
NixPkgs; it doesn't look like there is a consensus that a working 
auto-updating infrastructure is needed (look at monitor.nixos.org fate,
for example), and so I use it for packages I actually try to keep up to
date. Of course, I try to answer questions about it, too; I was even
shamed into writing a brief overview you have seen.

I do not believe in global adoption; it looks like most people are OK 
ignoring .upstream files, unlike things that split the actual Nix 
expressions into two files just for update reasons; I am willing to 
implement or help implementing any specific enough suggestions that 
would help you to also use it, of course.
