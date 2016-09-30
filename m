From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockroachdb: beta-20160915 -> beta-20160929
Date: Fri, 30 Sep 2016 21:25:42 +0000
Message-ID: <19111.c250856102@nixpkgs.nixlore.dev>
In-Reply-To: <19111@nixpkgs.nixlore.dev>
References: <19111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19111#issuecomment-250856102
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cockroachdb provides manpages, which are provided by running:

```
cockroach gen man
```

we actually could ship those as well.
