From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Switch default llvm to 3.5
Date: Wed, 04 Feb 2015 16:32:50 +0000
Message-ID: <6133.c72887386@nixpkgs.nixlore.dev>
In-Reply-To: <6133@nixpkgs.nixlore.dev>
References: <6133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6133#issuecomment-72887386
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat fixed the issue, testing the build locally now. I'll merge once it's working as the X dependency isn't an issue.

No idea about the RTTI stuff, @copumpkin or @gridaphobe?

Would be good to update to 3.5.1 but if there's not an immediate need I'd rather wait until the upcoming darwin churn has calmed down a bit and people aren't using long-term forks any more.
