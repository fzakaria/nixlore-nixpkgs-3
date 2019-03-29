From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add ensureDatabases & ensureUsers options
Date: Fri, 29 Mar 2019 00:55:39 +0000
Message-ID: <56720.c477824368@nixpkgs.nixlore.dev>
In-Reply-To: <56720@nixpkgs.nixlore.dev>
References: <56720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56720#issuecomment-477824368
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst Given the mysql module has the same issue of creating database+users+permissions in the services postStart would you be happy to merge without a separate service? The separate service sounds like a good idea, but possibly out of scope for what I'm trying to do here (ie. make postgresql on par with mysql, which currently creates databases+users+permissions in the postStart).
