From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix compiled-in /bin/bash in foomatic filters
Date: Tue, 23 Dec 2014 10:21:53 +0000
Message-ID: <5428.c67937900@nixpkgs.nixlore.dev>
In-Reply-To: <5428@nixpkgs.nixlore.dev>
References: <5428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5428#issuecomment-67937900
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Auch. One nitpick: it would be better to use only a patch or a substitute function, but not both. See https://github.com/NixOS/nixpkgs/pull/5442/files#diff-c109a22f541f16c813347a177304218fR16
