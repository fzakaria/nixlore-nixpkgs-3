From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] alsa-tools-1.0.29: add initial package
Date: Tue, 13 Oct 2015 10:56:55 +0000
Message-ID: <10369.c147682828@nixpkgs.nixlore.dev>
In-Reply-To: <10369@nixpkgs.nixlore.dev>
References: <10369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10369#issuecomment-147682828
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right, that is because you have overwritten `buildPhase`. If you know that this project can be build in parallel, take a look at the default build phase.
