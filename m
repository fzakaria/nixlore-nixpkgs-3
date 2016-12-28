From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ricochet: 1.1.2 -> 1.1.4
Date: Wed, 28 Dec 2016 13:40:39 +0000
Message-ID: <21458.c269478394@nixpkgs.nixlore.dev>
In-Reply-To: <21458@nixpkgs.nixlore.dev>
References: <21458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21458#issuecomment-269478394
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@np can you check the Travis result? It looks like pythonOlder hasn't been imported in the derivation context.

EDIT: urlscan is unrelated to this PR, someone has broken master
EDIT2: fixed in 842a3010e1593db3a8172117fddb7315eaaa0a74
