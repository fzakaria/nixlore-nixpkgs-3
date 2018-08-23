From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcre2: fetch src from HTTPS instead of FTP
Date: Thu, 23 Aug 2018 14:57:12 +0000
Message-ID: <45505.c415448873@nixpkgs.nixlore.dev>
In-Reply-To: <45505@nixpkgs.nixlore.dev>
References: <45505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45505#issuecomment-415448873
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned, HTTPS is never worse and often significantly better than FTP.  Sha unchanged:

```
% nix-prefetch-url https://ftp.pcre.org/pub/pcre/pcre2-10.31.tar.bz2
1b389pzw91k1hzydsh4smdsxyppwz4pv74m3nrvy8rda0j3m6zg0
```

@GrahamcOfBorg build pcre2
