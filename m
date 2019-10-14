From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: 3.28.0 -> 3.30.0, sqlite-analyzer: 3.28.0 -> 3.30.0, resolves #70127 and #68583
Date: Mon, 14 Oct 2019 19:20:37 +0000
Message-ID: <70593.c541869635@nixpkgs.nixlore.dev>
In-Reply-To: <70593@nixpkgs.nixlore.dev>
References: <70593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70593#issuecomment-541869635
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran the compilation for both on NixOS, and both succeeded. Also tested that this indeed fixes the issue using the snippet from https://www.sqlite.org/src/info/e4598ecbdd18bd82945f6029013296690e719a62 .

Pinging @edolstra as @eelco is non-existent.
