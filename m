From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Easy to check to be unquestionably good changes
Date: Wed, 25 Mar 2015 17:26:11 +0000
Message-ID: <6968.c86131401@nixpkgs.nixlore.dev>
In-Reply-To: <6968@nixpkgs.nixlore.dev>
References: <6968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6968#issuecomment-86131401
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti They _are_ related. Now that all the meaningful changes were rejected as too complicated, all they do is transform `import` into `callPackage`, add `config`, and fix trivial bugs that can be found by building a configuration with only that package in `systemPackages` and trying to run it.
