From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [19.09] gitea: 1.9.6 -> 1.10.1
Date: Thu, 09 Jan 2020 12:32:34 +0000
Message-ID: <73741.c572541601@nixpkgs.nixlore.dev>
In-Reply-To: <73741@nixpkgs.nixlore.dev>
References: <73741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73741#issuecomment-572541601
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@foxit64 I thought the following statement from earlier in this thread would make the situation very clear:
> gitea 1.9.6 -> 1.10.0 introduces breaking changes: https://github.com/go-gitea/gitea/releases/tag/v1.10.0

So the answer is no, an upgrade from NixOS `19.03` to `20.03` will not "work" without sysadmin intervention. Users expect (or at least users **should** expect) that between major releases of NixOS they will need to read release notes and deal with any potential issues. The same is true for any distribution which makes releases.
