From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] tinc: Mention in docs that the host name may not be used verbatim.
Date: Sat, 27 May 2017 15:18:52 +0000
Message-ID: <26157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26157
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Source:

  https://github.com/gsliepen/tinc/blob/5c344f297682cf11793407fca4547968aee22d95/src/net_setup.c#L341

###### Motivation for this change

This can lead to confusion / misconfiguration if not mentioned.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26157
base-commit: 6b999f3c42607342231b6fe119fcf0f934f40fd8
