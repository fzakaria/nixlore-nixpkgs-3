From: "samuelrivas" <samuelrivas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't use `encoding-io` in `ghcWithPackages`
Date: Wed, 20 Feb 2019 07:14:09 +0000
Message-ID: <55854.c465453994@nixpkgs.nixlore.dev>
In-Reply-To: <55854@nixpkgs.nixlore.dev>
References: <55854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55854#issuecomment-465453994
X-GitHub-Login: samuelrivas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The code probably works, but doesn't look like its actively maintained.
> Still you can try file an [upstream](https://github.com/TerrorJack/encoding-io) issue.

Yeah, I'll do that. I didn't know about `doJailbreak`, thanks for the tip.

A question, however. I assumed that the packages in vanilla `haskellPackages` are supposed to at least build in their (nixpkgs) upstream version, but this doesn't seem to be the case. Is there any kind of guarantee on the coherence of the ghc and library versions?
