From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerdpUnstable: 1.2.0-beta1+andoid7 -> git master
Date: Sat, 07 May 2016 17:52:23 +0000
Message-ID: <15290.c217656018@nixpkgs.nixlore.dev>
In-Reply-To: <15290@nixpkgs.nixlore.dev>
References: <15290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15290#issuecomment-217656018
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, the only users of `freerdp` (per git grep) are remmina, krdc, and weston, where weston is the only one using unstable.

Looks to me like it's time for a cleanup. Using an ancient and vulnerable version of freerdp as the default is terrible, at any rate. I don't know much about freerdp nor do I use it, though, so it's not something I'll be working on ...
