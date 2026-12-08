From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anomaly-hex: 3.4.0 -> 3.8.1
Date: Tue, 08 Dec 2026 21:04:54 +0000
Message-ID: <595970.c7531218670@nixpkgs.nixlore.dev>
In-Reply-To: <595970@nixpkgs.nixlore.dev>
References: <595970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595970#issuecomment-7531218670
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208210454.cE_GUwnxvCuBAkhyBlHtpOhutvzu2mT4SQDKw55JzJc@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 595970`
Commit: `4defa7adc69ae99b8f60286512f6d0bcd7fb383a`

---
### `x86_64-linux`

  ✅ 1 package built:

- anomaly-hex

Smoke test on `x86_64-linux`:
```
$ hex --version
hex 3.6.0
$ hex annotate --help
# exits 0, lists annotate subcommands (start/stop/cancel/…)
```
