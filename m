From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: add authentication option
Date: Thu, 12 Sep 2019 11:11:13 +0000
Message-ID: <68353.c530777924@nixpkgs.nixlore.dev>
In-Reply-To: <68353@nixpkgs.nixlore.dev>
References: <68353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68353#issuecomment-530777924
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @aanderse Using `types.either` to ensure backwards compatibility was my first approach for the postgresql work I did. Unfortunately, it doesn't work very well with the documentation generation - the submodule options will be missing in the manual.

@talyz sounds like a bug. I wonder if @Infinisil has any thoughts on that, as I've seen him use it a fair amount.
