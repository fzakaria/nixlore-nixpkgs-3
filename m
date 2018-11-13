From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add setup-hooks for scons and waf
Date: Tue, 13 Nov 2018 03:59:27 +0000
Message-ID: <50293.c438126028@nixpkgs.nixlore.dev>
In-Reply-To: <50293@nixpkgs.nixlore.dev>
References: <50293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50293#issuecomment-438126028
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you missed ns-3 but that's lucky since I've changed the package a bit, I can take care of updating it. I've meant to do something like this for waf but never found the time. Very happy you did it. Waf does break its interface on a regular basis, how easy is it to specify a different waf version ?
I will try to review it this week.
