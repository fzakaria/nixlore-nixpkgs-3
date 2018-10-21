From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickhouse: 18.10.3 -> 18.12.17
Date: Sun, 21 Oct 2018 13:06:30 +0000
Message-ID: <47075.r166784525@nixpkgs.nixlore.dev>
In-Reply-To: <47075@nixpkgs.nixlore.dev>
References: <47075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47075#pullrequestreview-166784525
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Completed nox-review (that was a long build...) :

```shell
lrwxrwxrwx 1 xxxxx users 63 21 oct.  14:58 result -> /nix/store/k9aggcrqr0qldgy63y06fnsh8nlwjrvr-clickhouse-18.12.17

$ /nix/store/k9aggcrqr0qldgy63y06fnsh8nlwjrvr-clickhouse-18.12.17/bin/clickhouse-client --version
ClickHouse client version 18.12.17.
```

Reviewed-by: c0bw3b <c0bw3b@users.noreply.github.com>
