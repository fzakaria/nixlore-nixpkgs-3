From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Backport Qt 5.5 improvements to release-15.09
Date: Tue, 10 Nov 2015 14:54:15 +0000
Message-ID: <10918.c155441038@nixpkgs.nixlore.dev>
In-Reply-To: <10918@nixpkgs.nixlore.dev>
References: <10918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10918#issuecomment-155441038
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to nox-review (which completed successfully), it only touches these derivations:
qtcreator stellarium teamspeak_client qt5Full. I also tested qtcreator with qt55 (local change). It works.

I think it's ready for merge.
