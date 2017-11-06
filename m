From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sage: 6.8 -> 8.0
Date: Mon, 06 Nov 2017 00:56:56 +0000
Message-ID: <31298.c342020827@nixpkgs.nixlore.dev>
In-Reply-To: <31298@nixpkgs.nixlore.dev>
References: <31298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31298#issuecomment-342020827
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I have no Idea, I thought it would be best to take an optimistic approach and restrict it when its not working. If I'd restrict the platform to linux now, probably nobody would test it for other platforms.

I think we try to follow a reasonable estimation of success chances. I don't think there is a policy that is actually followed. But this is a huge heavy build (hopefully someone will find a way to make it smaller), and it is known to be brittle, so I would recommend restricting testing it on Darwin to people who know how to override `meta.broken`
