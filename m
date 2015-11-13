From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rsnapshot service: Avoid package rebuild, create+use /etc/rsnapshot.conf
Date: Fri, 13 Nov 2015 21:53:59 +0000
Message-ID: <10988.c156570054@nixpkgs.nixlore.dev>
In-Reply-To: <10988@nixpkgs.nixlore.dev>
References: <10988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10988#issuecomment-156570054
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally, I (ab)use the current behavior: the daemon runs with it's
own configuration (common to many machines) and /etc/rsnapshot.conf
describes a different one, private to the host.

So I'd like to have a choice.
