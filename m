From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] services.logstash: default options, examples and address update
Date: Fri, 13 Jan 2017 09:08:32 +0000
Message-ID: <21311.c272394897@nixpkgs.nixlore.dev>
In-Reply-To: <21311@nixpkgs.nixlore.dev>
References: <21311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21311#issuecomment-272394897
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@psub i cannot reproduce the build error described by @Mic92 https://gist.github.com/makefu/63f4defda611a4f859a843c8a542b1e1
The patch by mic also makes use of /var/log/boot.log which in my case is not available. What we can do is simply use the generator input to have "something".

Adding a separate user for logstash was not in scope of this PR - it was simply for cleaning up insane defaults.
