From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME v2 [support for wildcard certificates]
Date: Wed, 16 May 2018 09:15:01 +0000
Message-ID: <35168.c389451939@nixpkgs.nixlore.dev>
In-Reply-To: <35168@nixpkgs.nixlore.dev>
References: <35168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35168#issuecomment-389451939
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly for wildcard certificates generation they currently only support dns-01 challenge mechanism, and that means client at each regeneration adds TXT record with new token (via DNS hoster API). And that's
1. not secure solution
2. requires support from DNS hoster

Would be great if they come with more practical solution
