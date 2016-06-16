From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Metasploit Update -- 3.3.1 -> 4.12.5
Date: Thu, 16 Jun 2016 09:26:49 +0000
Message-ID: <16256.c226434364@nixpkgs.nixlore.dev>
In-Reply-To: <16256@nixpkgs.nixlore.dev>
References: <16256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16256#issuecomment-226434364
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last time I tried it didn't support the "gemspec" directive so that might be the issue. bundlerEnv also doesn't support gemspec or path dependencies. If only it was published on rubygems.org, then it would be easy...
