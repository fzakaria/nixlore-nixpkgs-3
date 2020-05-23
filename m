From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add statements option to replace the ensureDatabases and ensureUsers options
Date: Sat, 23 May 2020 23:02:52 +0000
Message-ID: <84146.c633151510@nixpkgs.nixlore.dev>
In-Reply-To: <84146@nixpkgs.nixlore.dev>
References: <84146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84146#issuecomment-633151510
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@datafoo thanks for sharing that. I'm sure some people would find that very useful.

The `ensureDatabase` options continue to grow into more and more of a problem. Now a `zabbix` [update](https://github.com/NixOS/nixpkgs/pull/87712) is being held back as the default `ensureDatabase` encoding isn't compatible (for `mysql`). The `ensureDatabase` options aren't powerful enough, but if we extend them any further they aren't reproducible. I really want to proceed with this PR, but feel like more feedback, or at least people nodding in agreement (or even just giving this comment :+1:) is required.

Anyone?
