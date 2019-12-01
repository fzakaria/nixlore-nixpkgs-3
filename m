From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-abrmd: 2.2.0 -> 2.3.0
Date: Sun, 01 Dec 2019 10:38:09 +0000
Message-ID: <74665.c560089973@nixpkgs.nixlore.dev>
In-Reply-To: <74665@nixpkgs.nixlore.dev>
References: <74665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74665#issuecomment-560089973
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the release notes:
```
[...]
Changed
    Replaced custom dynamic TCTI loading code with libtss2-tctildr from
    upstream tpm2-tss repo.
[...]
```

As the TCTI loading tends to cause some issues with stripped RPATHS and non-FHS, I'll give this some thorough testing.
