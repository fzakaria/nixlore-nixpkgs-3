From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libxnd, libndtypes: refactor add support for darwin
Date: Thu, 13 Sep 2018 18:53:09 +0000
Message-ID: <46578.c421113760@nixpkgs.nixlore.dev>
In-Reply-To: <46578@nixpkgs.nixlore.dev>
References: <46578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46578#issuecomment-421113760
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I only have a vague understanding of this, somebody like @Ericson2314 can probably explain this better. But we explicitly set `LD=ld` in the stdenv which is probably what exposed the issue.
