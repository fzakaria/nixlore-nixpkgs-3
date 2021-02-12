From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP agda: Add libraries semi-automatically from package-index
Date: Fri, 12 Feb 2021 11:17:18 +0000
Message-ID: <87903.c778135327@nixpkgs.nixlore.dev>
In-Reply-To: <87903@nixpkgs.nixlore.dev>
References: <87903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87903#issuecomment-778135327
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You mean, potentially? Often Agda libraries will still compile with a newer Agda.

I know for a fact that `standard-library-1.5` does not compile with current master agda for example. I would consider this quite a large breakage (I am referring to major versions, bug fix versions are fine)
