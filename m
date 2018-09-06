From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Deprecate platform aliases
Date: Thu, 06 Sep 2018 15:44:15 +0000
Message-ID: <45717.c419143312@nixpkgs.nixlore.dev>
In-Reply-To: <45717@nixpkgs.nixlore.dev>
References: <45717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45717#issuecomment-419143312
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current state of this PR's changes is confusing:
> "... Please use `stdenv.system` or `stdenv.hostPlatform.system`."
> "`stdenv.system` is deprecated since 18.09. Please use `stdenv.hostPlatform.system`."
