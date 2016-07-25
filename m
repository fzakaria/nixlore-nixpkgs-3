From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Incompatible services.phpfpm change
Date: Mon, 25 Jul 2016 16:02:57 +0000
Message-ID: <17253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17253
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

PR https://github.com/NixOS/nixpkgs/pull/16132 removed `services.phpfpm.poolConfigs` and replaced
it with `services.phpfpm.pools` of different option type. Before the NixOS 16.09 release I think we should either revert that change or bring back the  `services.phpfpm.poolConfigs` interface, but print warnings when being used.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17253
