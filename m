From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyproj: enable tests, use bundled proj by default
Date: Thu, 18 May 2017 13:00:40 +0000
Message-ID: <25870.c302396475@nixpkgs.nixlore.dev>
In-Reply-To: <25870@nixpkgs.nixlore.dev>
References: <25870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25870#issuecomment-302396475
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm for 1.9.5.1 the only log info is

> update from latest proj git

So I think it's best summed up as "unspecified version".

(this is why I advocate using git submodules when it's _absolutely positively_ necessary to bundle/fork a dependency)
