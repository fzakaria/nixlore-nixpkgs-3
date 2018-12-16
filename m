From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: fix build on darwin
Date: Sun, 16 Dec 2018 09:07:19 +0000
Message-ID: <52014.c447627672@nixpkgs.nixlore.dev>
In-Reply-To: <52014@nixpkgs.nixlore.dev>
References: <52014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52014#issuecomment-447627672
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 not sure if it's worth it to cherry pick this to master, it doesn't cause any rebuilds on linux at least. Though it would rebuild a bunch of stuff which would become obsolete as soon as your glu commit hits master. (sorry for breaking darwin btw. will be more careful in the future).
