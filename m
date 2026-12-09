From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anomaly-hex: 3.4.0 -> 3.9.1
Date: Wed, 09 Dec 2026 18:01:55 +0000
Message-ID: <595970.c7560872535@nixpkgs.nixlore.dev>
In-Reply-To: <595970@nixpkgs.nixlore.dev>
References: <595970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595970#issuecomment-7560872535
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209180155.cY9l3EwXn8BT7i_a7LKPXEaFVnQRCMOGxijEr4Qgj6Q@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 595970`
Commit: `9955b0c4ba19985a7f3489d15f3e390652ed420f`

---
### `x86_64-linux`

  ✅ 1 package built:

- anomaly-hex

Smoke test on `x86_64-linux`:
```
$ hex --version
hex 3.7.0
$ hex annotate --help
# exits 0, lists annotate subcommands (start/stop/cancel/…)
```
