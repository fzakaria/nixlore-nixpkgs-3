From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix/lm sensors sensord
Date: Thu, 30 Nov 2017 10:39:50 +0000
Message-ID: <32172.c348150313@nixpkgs.nixlore.dev>
In-Reply-To: <32172@nixpkgs.nixlore.dev>
References: <32172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32172#issuecomment-348150313
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The release-17.09 branch is only supposed to receive bug fixes and security updates. Even when it's a fix it's usually better to get it merged into master first and then cherry-picked onto the release-17.09 branch by one of the maintainers.

If you can rebase your change on top of master, the rest is looking good.
