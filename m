From: "SmilingHorse" <SmilingHorse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qsynth broken in 19.03
Date: Tue, 16 Apr 2019 04:30:23 +0000
Message-ID: <59672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59672
X-GitHub-Login: SmilingHorse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@magnetophon 
hydra seems to be trying to compile the older version so I'm guessing your recent 0.5.5 update wasn't merged/back-ported to stable properly/yet?
https://hydra.nixos.org/job/nixos/release-19.03/nixpkgs.qsynth.x86_64-linux

btw, 0.5.6 was released a few days ago too.

p.s. to clarify, unstable is fine.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59672
