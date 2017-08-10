From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Thu, 10 Aug 2017 23:10:21 +0000
Message-ID: <26805.c321697484@nixpkgs.nixlore.dev>
In-Reply-To: <26805@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#issuecomment-321697484
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@periklis I've redone this to support specifying both the host and target platforms of dependencies, as opposed to assuming `dep-host=plats[n]; dep-target=plats[n+1]`. You can compare `cross-elegant-old` to see the difference.

 I still need to rewrite documentation and debug a bunch, however. And for that + your input on the design we should sync up / I should write the meta issue.
