From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add statements option to replace the ensureDatabases and ensureUsers options
Date: Sun, 24 May 2020 00:44:22 +0000
Message-ID: <84146.c633160170@nixpkgs.nixlore.dev>
In-Reply-To: <84146@nixpkgs.nixlore.dev>
References: <84146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84146#issuecomment-633160170
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar thanks for your comments. My thought would be to eliminate and replace the `ensureDatabase` and `ensureUsers` options from both `mysql` and `postgresql`, as opposed to supplementing them. I think the `ensure*` options are fundamentally a less than favourable match for NixOS.
