From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] [WIP] environment.etc: loaOf -> attrsOf
Date: Mon, 26 Aug 2019 08:52:35 +0000
Message-ID: <67458.c524779092@nixpkgs.nixlore.dev>
In-Reply-To: <67458@nixpkgs.nixlore.dev>
References: <67458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67458#issuecomment-524779092
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It just needs a lot of testing but I don't have the time/resources to test all the software I touched.
It may be actually better to split it into several PRs, for example:

- remove uses of lists in loaOf types in nixpkgs: one for `environment.etc`, another for `users.users`...
- actually deprecated loaOf
