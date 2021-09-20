From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: groff PDF driver is broken
Date: Mon, 20 Sep 2021 14:16:56 +0000
Message-ID: <53056.c922970724@nixpkgs.nixlore.dev>
In-Reply-To: <53056@nixpkgs.nixlore.dev>
References: <53056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53056#issuecomment-922970724
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-shell --pure -p man-db groff.out groff.perl
[nix-shell:~]$ man --troff-device=pdf man
```

Works for me. Can you confirm @Profpatsch?
