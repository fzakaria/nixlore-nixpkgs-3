From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sage: 6.8 -> 8.0
Date: Mon, 06 Nov 2017 01:38:43 +0000
Message-ID: <31298.c342024772@nixpkgs.nixlore.dev>
In-Reply-To: <31298@nixpkgs.nixlore.dev>
References: <31298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31298#issuecomment-342024772
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we try to follow a reasonable estimation of success chances. I don't think there is a policy that is actually followed. But this is a huge heavy build (hopefully someone will find a way to make it smaller), and it is known to be brittle, so I would recommend restricting testing it on Darwin to people who know how to override `meta.broken`

My concern was that nobody would actually know that it was available and so nobody would test it.

But I'm fine with changing it, maybe someone with a darwin system will see the commit and test.
