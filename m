From: "dnadlinger" <dnadlinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cpython: Use optimizations, for a 25% speedup.
Date: Fri, 03 Apr 2020 15:59:46 +0000
Message-ID: <84072.c608522619@nixpkgs.nixlore.dev>
In-Reply-To: <84072@nixpkgs.nixlore.dev>
References: <84072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84072#issuecomment-608522619
X-GitHub-Login: dnadlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gnprice: Many thanks for the detailed (!) response! Let's just go for `--enable-optimizations` for the time being, as this is also unambiguously recommended by upstream.

I'd love to post more detailed data, but unfortunately, it will take me a while to access the machine where I ran the benchmarks due to lockdown-related silliness.
