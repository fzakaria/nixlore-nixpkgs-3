From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux-libre_latest: update automatically; fix build
Date: Mon, 16 Dec 2019 13:36:05 +0000
Message-ID: <75741.c566063895@nixpkgs.nixlore.dev>
In-Reply-To: <75741@nixpkgs.nixlore.dev>
References: <75741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75741#issuecomment-566063895
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maintainers of kernel have to be ok with picking up this one, as it makes it update the libre one.

Absolutely, hence the request for a review from @NeQuissimus. fwiw, I don’t think the kernel maintainers have any responsibility for ensuring Linux-libre build after updating it — this is just something that needs to be done at the same time. The alternative would be I write a bot to do it, which would just be more annoying for everyone I suspect.
