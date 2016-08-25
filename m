From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rust: bump registry and racerd
Date: Thu, 25 Aug 2016 08:49:48 +0000
Message-ID: <17944.c242320352@nixpkgs.nixlore.dev>
In-Reply-To: <17944@nixpkgs.nixlore.dev>
References: <17944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17944#issuecomment-242320352
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@steveeJ Sorry, `exa` still fails, even with a fixed hash. Seems like it's impure. Could you remove that commit from this PR? I think we should fix this in a separate PR.
