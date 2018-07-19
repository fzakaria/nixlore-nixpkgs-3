From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage: use fix' to allow deep overriding of `pkgs` from within Nixpkgs
Date: Thu, 19 Jul 2018 22:32:01 +0000
Message-ID: <43828.c406434401@nixpkgs.nixlore.dev>
In-Reply-To: <43828@nixpkgs.nixlore.dev>
References: <43828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43828#issuecomment-406434401
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't you really want `makeExtensible`?  This is what @nbp removed at one point. I'll find commit in a bit.
