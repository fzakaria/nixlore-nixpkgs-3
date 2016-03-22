From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Rust updates
Date: Tue, 22 Mar 2016 19:43:00 +0000
Message-ID: <14088.c199982931@nixpkgs.nixlore.dev>
In-Reply-To: <14088@nixpkgs.nixlore.dev>
References: <14088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14088#issuecomment-199982931
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a DO vps running Debian:

```
output path ‘/nix/store/w7xm9dwjjn3y2fglr0dsiajaxmix3n0i-exa-2016-03-22-fetch’ has r:sha256 hash ‘18anwh235kzziq6z7md8f3rl2xl4l9d4ivsqw9grkb7yivd5j0jk’ when ‘1rg4gxx8m2q47m3mzlw3g4a6351dj513k9m740r0qh63p4v8yncc’ was expected
```

Which is actually the same as on Travis.

:confused:
