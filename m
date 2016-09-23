From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Run riak with its `dataDir` as `HOME` so Erlang cookie can be written
Date: Fri, 23 Sep 2016 00:49:26 +0000
Message-ID: <18853.c249070677@nixpkgs.nixlore.dev>
In-Reply-To: <18853@nixpkgs.nixlore.dev>
References: <18853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18853#issuecomment-249070677
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kvz Thanks for catching/fixing this! I think the env var approach is fine, and we can always change it later if we have a real need.
