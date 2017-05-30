From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: impossible constraints of pythonPackages.trezor_agent and electrum
Date: Tue, 30 May 2017 17:03:31 +0000
Message-ID: <26249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26249
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`electrum` and `trezor_agent` both require the two packages:
1. `keepkey` which requires `hidapi` == 0.7.99.post15
2. `trezor` which requires `hidapi` >= 0.7.99.post20

The constraints are impossible to satisfy simultaneously.
Can we disable this madness entirely? Possible workaround besides downgrading?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26249
