From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/haproxy: remove broken default 'config'
Date: Sun, 22 Feb 2015 11:33:59 +0000
Message-ID: <6512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6512
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

HAProxy fails to start with the default 'config'. Better disable it and
assert that the user provides a suitable 'config'. (AFAICS, there cannot
really be a default config file for HAProxy.)

---

Anyone familiar with HAProxy that can confirm this? I think either we should remove the default config or fix it (if there is such a thing as a default HAProxy config).

CC @garbas

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6512
base-commit: 419a4166a794f5178862f43038d797f4fc918994
