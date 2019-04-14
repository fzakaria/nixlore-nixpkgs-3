From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gdm: use provided PAM login configuration wherever possible
Date: Sun, 14 Apr 2019 13:43:21 +0000
Message-ID: <21860.r226396258@nixpkgs.nixlore.dev>
In-Reply-To: <21860@nixpkgs.nixlore.dev>
References: <21860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21860#pullrequestreview-226396258
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for picking this up again :heart: I've been using the previous version without issue for a while.

The changes looks good, nice getting rid of all the bloat.

`gnome-keyring` is now started when logging in to a console too. So I checked that it works logging in to a console before logging in to a gnome session, which it does :+1: 

Lets merge :rocket:

Reviewed-by: hedning <hedning@users.noreply.github.com>
