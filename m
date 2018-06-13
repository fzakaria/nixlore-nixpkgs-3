From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdf-tools: fix build
Date: Wed, 13 Jun 2018 22:41:03 +0000
Message-ID: <41940.c397110933@nixpkgs.nixlore.dev>
In-Reply-To: <41940@nixpkgs.nixlore.dev>
References: <41940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41940#issuecomment-397110933
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if there's an official policy on this, but I usually version things like this as "${lastVersion}-${gitDate}-git", i.e. I would do "0.80-20180429-git". This way `lib.versionOlder` works as expected and it is unambitious.
