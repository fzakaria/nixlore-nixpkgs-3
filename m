From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC cannot print its configuration options
Date: Sun, 02 Oct 2016 23:01:11 +0000
Message-ID: <19151.c251002270@nixpkgs.nixlore.dev>
In-Reply-To: <19151@nixpkgs.nixlore.dev>
References: <19151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19151#issuecomment-251002270
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I have some time I'll take a look at whatever patch removes the ability right now. If one can just sed a built-time log file, should be easy enough. If one needs to patch some C in GCC probably not worth it.
