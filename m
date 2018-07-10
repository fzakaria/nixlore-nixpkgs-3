From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [wip] haskell: add core libraries logic to remove need for global package db
Date: Tue, 10 Jul 2018 20:57:59 +0000
Message-ID: <43300.c403963526@nixpkgs.nixlore.dev>
In-Reply-To: <43300@nixpkgs.nixlore.dev>
References: <43300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43300#issuecomment-403963526
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is currently blocked on an issue that I have been unable to debug:
```
Configuring hscolour-1.24.4...
Dependency base <10: using base-4.12.0.0
Dependency containers -any: using containers-0.6.0.1
Dependency base <10: using base-4.12.0.0
Dependency containers -any: using containers-0.6.0.1
<command line>: unknown package: rts
```
It looks like it picks up base but not rts?
