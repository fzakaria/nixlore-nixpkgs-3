From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add collectd module
Date: Wed, 17 Sep 2014 18:11:52 +0000
Message-ID: <4056.c55935937@nixpkgs.nixlore.dev>
In-Reply-To: <4056@nixpkgs.nixlore.dev>
References: <4056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4056#issuecomment-55935937
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@offlinehacker, IMHO, don't bother with reverting, just continue improving upon what's in master.

Btw, I'm still wondering why you want a pidFile option instead of just hardcoding /run/...?
