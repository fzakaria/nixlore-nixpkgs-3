From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added snmp support to collectd
Date: Thu, 23 Jun 2016 14:48:55 +0000
Message-ID: <16458.c228074183@nixpkgs.nixlore.dev>
In-Reply-To: <16458@nixpkgs.nixlore.dev>
References: <16458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16458#issuecomment-228074183
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm (build)testing it locally. Will push (to master) when everything passes.

For next time:
- Make pulls against master branch (we cherry-pick/backport to release branches, not the other way around)
- Commit messages should be "package: what"
- Commit messages should be "imperative": "add snmp support", not "added snmp support"
