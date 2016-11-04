From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudnn5_cudatoolkit80: adding to main repo
Date: Fri, 04 Nov 2016 10:17:53 +0000
Message-ID: <20132.c258391285@nixpkgs.nixlore.dev>
In-Reply-To: <20132@nixpkgs.nixlore.dev>
References: <20132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20132#issuecomment-258391285
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mdaiter 

> Travis CI says it's because the log file has exceeded 4 MB

This happens often, you can ignore the Travis failure (we typically don't rely on Travis anymore).

Anyway, we cannot test whether it works because it needs a file that most of us won't be able to access.
And that brings me to the next point. Packages need maintainers. Could you add yourself as maintainer?
