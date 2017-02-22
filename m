From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hostapd-2.6: libressl patches.
Date: Wed, 22 Feb 2017 06:09:30 +0000
Message-ID: <23067.c281578933@nixpkgs.nixlore.dev>
In-Reply-To: <23067@nixpkgs.nixlore.dev>
References: <23067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23067#issuecomment-281578933
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least one of the hashes seems to be wrong:

```
output path ‘/nix/store/ibdifh4g0nwp1g4cnjal9qch613dvngd-?id=0d42179e1246f996d334c8bd18deca469fdb1add’ has sha256 hash ‘1d7ki0hmmxpj4qnc0svz0m6rx8s5yj39d1khcx8hjw8hvhqmhz3w’ when ‘0w5n3ypwavq5zlyfxpcyvbaf96g59xkwbw9xwpjyzb7h5j264615’ was expected
```
