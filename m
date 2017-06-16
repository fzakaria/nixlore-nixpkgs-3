From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 17.03's nixStable can't be used to build 17.03
Date: Fri, 16 Jun 2017 08:02:00 +0000
Message-ID: <26600.c308961089@nixpkgs.nixlore.dev>
In-Reply-To: <26600@nixpkgs.nixlore.dev>
References: <26600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26600#issuecomment-308961089
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See the [security advisory](https://groups.google.com/forum/m/#!topic/nix-security-announce/oXnpAOSK4ws): 

>On macOS, the restriction is implemented using the existing sandbox
>mechanism, which now uses a minimal "allow all except the creation of
>setuid/setgid binaries" profile when regular sandboxing is disabled.
