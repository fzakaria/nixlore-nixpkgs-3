From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] [RFC] get lua support closer to python
Date: Mon, 19 Nov 2018 07:35:39 +0000
Message-ID: <33903.c439797504@nixpkgs.nixlore.dev>
In-Reply-To: <33903@nixpkgs.nixlore.dev>
References: <33903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33903#issuecomment-439797504
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now the new infra is pretty much in parallel with the older one (so rebase are straightforward; new packages override legacy ones) and while I've spent much time checking some plugins, I guess it's reasonable to enable them little by little.
I will try to open up smaller PRs. I will need to change the interpreters a bit and I will need to add a new function buildLuarocksPackage (instead of changing buildLuaPackage like I did, so that both can coexist).
