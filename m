From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add eid-mw: authenticate & sign with Belgian eID identity cards
Date: Wed, 26 Nov 2014 06:12:04 +0000
Message-ID: <5125.c64519565@nixpkgs.nixlore.dev>
In-Reply-To: <5125@nixpkgs.nixlore.dev>
References: <5125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5125#issuecomment-64519565
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks great except that I don't think the modutil should be run as root? 

How about adding a shell script the user can run, and then a module could make that part of the user profile at some later point maybe.
