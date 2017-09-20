From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang: introduce "no X" variation
Date: Wed, 20 Sep 2017 18:40:40 +0000
Message-ID: <29603.r64076082@nixpkgs.nixlore.dev>
In-Reply-To: <29603@nixpkgs.nixlore.dev>
References: <29603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29603#pullrequestreview-64076082
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I am unsure if this is the right way to mark a package as a headless it in nixpkgs, but the code itself LGTM.

One thing we might consider is drop _odbc and _javac versions and keep normal, odbc+javac and a nox versions only. We have so many erlangs which needs to be built by Hydra, so that it seems suboptimal. I'll leave this decision to someone knowing nixpkgs ecosystem better. @LnL7, @cleverca22, any thoughts?

Reviewed-by: gleber <gleber@users.noreply.github.com>
