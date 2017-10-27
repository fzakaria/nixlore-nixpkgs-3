From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd user services shouldn't run as root and other "non-interactive" users
Date: Fri, 27 Oct 2017 03:43:35 +0000
Message-ID: <30712.c339864367@nixpkgs.nixlore.dev>
In-Reply-To: <30712@nixpkgs.nixlore.dev>
References: <30712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30712#issuecomment-339864367
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rvolosatovs you said:

> I'd say this should be configurable

You're saying that we should be able to define per service if it should run for root as well or a global switch of some kind? Can you share some details on your specific use case?
