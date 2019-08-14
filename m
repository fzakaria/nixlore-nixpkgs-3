From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Packages for the python coreapi client
Date: Wed, 14 Aug 2019 17:29:14 +0000
Message-ID: <66391.c521341732@nixpkgs.nixlore.dev>
In-Reply-To: <66391@nixpkgs.nixlore.dev>
References: <66391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66391#issuecomment-521341732
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
checkPhase = ''
  cd test/
  pytest
'';
```
you're over thinking it :)
