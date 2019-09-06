From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wtf: No longer use vendored dependencies
Date: Fri, 06 Sep 2019 08:34:25 +0000
Message-ID: <68189.c528765600@nixpkgs.nixlore.dev>
In-Reply-To: <68189@nixpkgs.nixlore.dev>
References: <68189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68189#issuecomment-528765600
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How will it work with the proxy and building in a sandbox?

Network access is allowed in fixed-input derivations, which is what we use to fetch go packages.
