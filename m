From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Deprecate platform aliases
Date: Tue, 04 Sep 2018 15:54:39 +0000
Message-ID: <45717.c418421272@nixpkgs.nixlore.dev>
In-Reply-To: <45717@nixpkgs.nixlore.dev>
References: <45717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45717#issuecomment-418421272
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For many of the cases, people cannot have possibly written...

Exactly! When they wrote the code, it wasn't sub par. And if they either haven't followed the cross stuff, or forget about the code they wrote---both highly likely scenarios on their own---they'll have no idea the code can be improved.

> Warning which I cannot disable

I have cleaned up Nixpkgs so all instances of the warning will be from user code they *can* fix. And I have no problem making deprecations disabled with some `config` option.
