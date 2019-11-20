From: "kolaente" <kolaente@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [19.09] gitea: 1.9.6 -> 1.10.1
Date: Wed, 20 Nov 2019 19:47:49 +0000
Message-ID: <73741.c556305338@nixpkgs.nixlore.dev>
In-Reply-To: <73741@nixpkgs.nixlore.dev>
References: <73741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73741#issuecomment-556305338
X-GitHub-Login: kolaente
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse You're right, we should advertise this more. I'll talk with the other maintainers about the option of at least supporting the last release with security fixes. We had some of that discussion in the past, and decided to not release an LTS version because of the reasons mentioned by @etu.
Since this was some time ago, it's maybe time to re-evaluate.

Another (workaround) option would be to not merge this until there is a security issue with 1.9.6 and then merge this. That way, we would keep breaking changes as long as possible from entering 19.09.
