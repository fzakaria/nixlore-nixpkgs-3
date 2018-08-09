From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: make sslCertificate and sslCertificateKey nullable
Date: Thu, 09 Aug 2018 16:54:01 +0000
Message-ID: <40932.c411825208@nixpkgs.nixlore.dev>
In-Reply-To: <40932@nixpkgs.nixlore.dev>
References: <40932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40932#issuecomment-411825208
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda I don't think that would work:

```
nix-repl> (a ? "hi")
error: undefined variable 'a' at (string):1:2
```
