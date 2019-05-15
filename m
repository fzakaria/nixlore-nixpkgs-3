From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iputils: 20190324 -> 20190515
Date: Wed, 15 May 2019 22:06:06 +0000
Message-ID: <61555.c492841103@nixpkgs.nixlore.dev>
In-Reply-To: <61555@nixpkgs.nixlore.dev>
References: <61555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61555#issuecomment-492841103
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill thanks for the feedback. Yes, setting `NO_SETCAP_OR_SUID` is a good idea, IIRC I've added another workaround for that during the last update so I can probably drop that as well.

I'll finish it tomorrow and marked it as work-in-progress to avoid confusion (would like to run a few more tests and the musl build - and I should also upstream that patch if no one beats me to it, but I want to generalize it first).
